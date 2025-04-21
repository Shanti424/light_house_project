class HuntController < ApplicationController
  before_action :authenticate_user!
  def index
    render :index
  end

  def register_lighthouse
    @lighthouses = current_user.lighthouses.where(registered_for_hunt: false)
    render :register
  end

  #post request
  def register
    lighthouse = current_user.lighthouses.find(params[:lighthouse_id])
    lighthouse.update(registered_for_hunt: true)
    redirect_to register_path, notice: "#{lighthouse.name} registered for scavenger hunt."
  end

  #view_registered light houses
  def view_registered
    @registered_lighthouses = Lighthouse.where(registered_for_hunt: true)
  end

end

