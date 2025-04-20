# frozen_string_literal: true

class LighthousesController < ApplicationController
  before_action :authenticate_vendor!
  before_action :set_lighthouse, only: %i[show edit update destroy]

  def index
    @lighthouses = current_vendor.lighthouses
    render :index
  end

  private

  def set_lighthouse
    @lighthouse = current_vendor.lighthouses.find(params[:id])
  end

  def lighthouse_params
    params.require(:lighthouse).permit(
      :name, :beacon_range, :height, :living_quarters,
      :power_source, :price, :description
    )
  end
end
