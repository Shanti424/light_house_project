class HuntController < ApplicationController
  before_action :authenticate_user!
  def index
    render :index
  end


    
  def register_lighthouse
    @lighthouses = Lighthouse
    .joins(order_items: { order: :user })
    .where(orders: { user_id: current_user.id })
    .where(registered_for_hunt: false)
    .distinct
    render :register
  end

  #post request
  def register
    lighthouse = Lighthouse.find(params[:lighthouse_id])
  
    if lighthouse.order_items.joins(:order).where(orders: { user_id: current_user.id }).exists?
      lighthouse.update(registered_for_hunt: true)
      redirect_to register_path, notice: "#{lighthouse.name} registered for scavenger hunt."
      return
    else
      redirect_to register_path, alert: "You can only register lighthouses you've purchased."
      return
    end
  end
  

  #view_registered light houses
  def view_registered
    @registered_lighthouses = Lighthouse.where(registered_for_hunt: true)
  end

end