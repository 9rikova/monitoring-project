class Payment < ApplicationRecord
  belongs_to :order
  delegate :user, to: :order

  after_save :update_metrics

  enum :kind, {
    charge: 0,
    refund: 1
  }, suffix: true, default: :charge

  enum :status, {
    hold: 0,
    in_process: 1,
    success: 2,
    failure: 3,
    canceled: 4
  }, suffix: true, default: :hold

  def process
    update(status: :in_process)

    Payments::ProcessJob.set(wait: 5.seconds).perform_later(self)
  end
  
  private

  def update_metrics
    if success_status?
      return Yabeda.payments_and_orders.money_total.increment({ status: :earned }, by: amount_cents) if charge_kind?

      Yabeda.payments_and_orders.money_total.increment({ status: :lost }, by: amount_cents)
    end
  end
end
