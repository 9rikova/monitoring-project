# frozen_string_literal: true

module Orders
  class MoveToInProgressJob < ApplicationJob
    def perform(order)
      order.update(status: :in_progress)
    end
  end
end
