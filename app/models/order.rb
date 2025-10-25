class Order < ApplicationRecord
  belongs_to :user
  has_many :payments, dependent: :restrict_with_error

  after_create :to_in_progress

  enum :status, {
    created: 0,
    in_progress: 1,
    canceled: 2,
    completed: 3,
    refunded: 4
  }, suffix: true, default: :created

  def refund
    return errors.add(:status, "can not be refunded") unless status == 'completed'

    payments.create(kind: :refund, amount_cents: payments.success_status.sum(&:amount_cents).to_i, status: :hold).process
    update(status: :refunded)

    Yabeda.payments_and_orders.orders_total.increment({ status: :refunded })
  end

  def cancel
    return errors.add(:status, "can not be canceled") unless status.in?(%w[created in_progress])

    payments.where(kind: :charge, status: :hold).update(status: :canceled)
    update(status: :canceled)

    Yabeda.payments_and_orders.orders_total.increment({ status: :canceled })
  end

  def complete
    return errors.add(:status, "can not be completed") unless status == 'in_progress'

    payments.where(kind: :charge, status: :hold).map(&:process)
    update(status: :completed)

    Yabeda.payments_and_orders.orders_total.increment({ status: :completed })
  end

  private

  def to_in_progress
    Orders::MoveToInProgressJob.set(wait: 2.seconds).perform_later(self)
  end
end
