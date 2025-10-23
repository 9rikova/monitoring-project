class OrdersController < ApplicationController
  after_action :update_user_last_seen_at

  def create
    amount_cents = rand(100_00..10_000_00)
    order = Order.create(user: current_user, total_amount_cents: amount_cents, status: :created)
    order.payments.create(amount_cents: amount_cents, status: :hold, kind: :charge)
    render json: { id: order.id }, status: :created
  end

  def cancel
    order.cancel

    if order.errors.any?
      render json: { errors: order.errors }, status: :unprocessable_entity
    else
      render json: { id: order.id }, status: :ok
    end
  end

  def refund
    order.refund

    if order.errors.any?
      render json: { errors: order.errors }, status: :unprocessable_entity
    else
      render json: { id: order.id }, status: :ok
    end
  end

  def complete
    order.complete

    if order.errors.any?
      render json: { errors: order.errors }, status: :unprocessable_entity
    else
      render json: { id: order.id }, status: :ok
    end
  end

  private

  def order
    @order ||= Order.find(params[:id])
  end

  def update_user_last_seen_at
    current_user.update_attribute(:last_seen_at, Time.now)
  end
end
