# frozen_string_literal: true

module Metrics
  class UpdateActiveUsersJob < ApplicationJob
    queue_as :default

    def perform
      Yabeda.payments_and_orders.active_users.set({}, User.where(last_seen_at: 1.day.ago..).count)
    end
  end
end
