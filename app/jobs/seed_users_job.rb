# frozen_string_literal: true

class SeedUsersJob < ApplicationJob
  queue_as :default

  def perform
    user_number = rand(1..15)
    user_number.times do
      User.create
      sleep(1)
    end
  end
end
