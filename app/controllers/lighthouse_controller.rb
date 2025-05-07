# frozen_string_literal: true

class LighthouseController < ApplicationController
  before_action :authenticate_user!

  def index
    @lighthouses = Lighthouse.where(sold: false)
    @purchased_lighthouse_ids = current_user.orders.joins(:order_items).pluck('order_items.lighthouse_id').uniq
  
    @lighthouses = @lighthouses.where(power_source: params[:power_source]) if params[:power_source].present?
  
    if params[:sort].present?
      case params[:sort]
      when 'price_asc'
        @lighthouses = @lighthouses.order(price: :asc)
      when 'price_desc'
        @lighthouses = @lighthouses.order(price: :desc)
      when 'name_asc'
        @lighthouses = @lighthouses.order(name: :asc)
      when 'name_desc'
        @lighthouses = @lighthouses.order(name: :desc)
      end
    end
  
    render :index
  end
  

  def search
    query = params[:query]
  
    if query.blank?
      flash[:alert] = "Search field cannot be blank."
      redirect_to home_path and return
    end
  
    @lighthouses = Lighthouse.where(sold: false).where('name ILIKE ?', "%#{query}%")
    render :index
  end
  
  
  

  def show
    @lighthouse = Lighthouse.find(params[:id])
  end

  def detail
    @lighthouse = Lighthouse.find(params[:id])
    @user_visit = @lighthouse.plan_visits.find_by(user: current_user)
  
    # Check if this lighthouse is purchased by the user
    @purchased = current_user.orders.joins(:order_items).where(order_items: { lighthouse_id: @lighthouse.id }).exists?
  
    render :detail
  end
  

  # Action to show the 'Plan a Visit' form
  def plan_visit
    @lighthouse = Lighthouse.find(params[:id])
  end

  # Action to handle the 'Schedule a Visit' form submission
  def schedule_visit
    @lighthouse = Lighthouse.find(params[:id])
    visit_date = params[:visit_date] # Get the selected date from the form

    # Assuming you have a Visit model to save the visit details
    visit = PlanVisit.new(user: current_user, lighthouse: @lighthouse, visit_date: visit_date)

    if visit.save
      redirect_to home_path(@lighthouse), notice: "Your visit has been scheduled for #{visit_date}."
    else
      flash.now[:alert] = 'There was an issue scheduling your visit.'
      render :plan_visit # Re-render the plan visit form if there's an error
    end
  end

  def cancel_visit
    @lighthouse = Lighthouse.find(params[:id])
    visit = @lighthouse.plan_visits.find_by(user: current_user)

    if visit
      visit.destroy
      flash[:notice] = 'Visit canceled successfully.'
    else
      flash[:alert] = 'No visit found to cancel.'
    end

    redirect_to home_path(@lighthouse)
  end
end
