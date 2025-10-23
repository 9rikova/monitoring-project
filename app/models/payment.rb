class Payment < ApplicationRecord
  belongs_to :order
  delegate :user, to: :order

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
end
