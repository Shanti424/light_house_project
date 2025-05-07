# frozen_string_literal: true

class ReviewsController < ApplicationController
  # before_action :authenticate_user!
  before_action :set_lighthouse

  def new
    @review = @lighthouse.reviews.build
  end

  def create
    @review = @lighthouse.reviews.build(review_params)
    @review.user = current_user

    if @review.save
      redirect_to orders_path(@lighthouse), notice: 'Review submitted!'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @review = @lighthouse.reviews.find(params[:id])
    if @review.user == current_user
      @review.destroy
      redirect_to order_path(@lighthouse), notice: 'Review deleted.'
    else
      redirect_to order_path(@lighthouse), alert: 'You can only delete your own reviews.'
    end
  end

  private

  def set_lighthouse
    @lighthouse = Lighthouse.find(params[:lighthouse_id])
  end

  def review_params
    params.require(:review).permit(:content, :rating)
  end
end
