# frozen_string_literal: true

class LighthousesController < ApplicationController
  before_action :authenticate_vendor!
  before_action :set_lighthouse, only: %i[show edit update destroy]

  def index
    @lighthouses = current_vendor.lighthouses
    render :index
  end

  def show
    render :show
  end

  def new
    @lighthouse = current_vendor.lighthouses.build
    render :new
  end

  def edit
    render :edit
  end

  def create
    @lighthouse = current_vendor.lighthouses.build(lighthouse_params)
    if @lighthouse.save
      redirect_to vendor_url, notice: 'Lighthouse created successfully.'
    else
      render :new
    end
  end

  def update
    if @lighthouse.update(lighthouse_params)
      redirect_to vendor_url, notice: 'Lighthouse updated successfully.'
    else
      render :edit
    end
  end

  def destroy
    @lighthouse.destroy
    redirect_to vendor_url, notice: 'Lighthouse deleted.'
  end

  private

  def set_lighthouse
    @lighthouse = current_vendor.lighthouses.find(params[:id])
  end

  def lighthouse_params
    params.require(:lighthouse).permit(
      :name,
      :description,
      :address,
      :price,
      :height,
      :beacon_range,
      :power_source,
      :living_quarters,
      :foghorn_equiptted,
      :image_url,
      :registered_for_hunt
    )
  end
end
