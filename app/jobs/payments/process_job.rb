# frozen_string_literal: true

module Payments
  class ProcessJob < ApplicationJob
    def perform(payment)
      success = rand > 0.2
      if success
        payment.update(status: :success)
      else
        payment.update(status: :failure)
      end
    end
  end
end
