class User < ApplicationRecord
  after_create :update_metrics

  private

  def update_metrics
    Yabeda.payments_and_orders.users_registered_total.increment({}, by: 1)
  end
end
