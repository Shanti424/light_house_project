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
      redirect_to home_path(@lighthouse), notice: 'Review submitted!'
    else
      render :new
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
