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

    if params[:lighthouse][:image].present?
      uploaded_file = params[:lighthouse][:image]
      filename = "#{SecureRandom.hex}_#{uploaded_file.original_filename}"
      filepath = Rails.public_path.join('uploads', filename)

      File.binwrite(filepath, uploaded_file.read)

      @lighthouse.image_url = filename
    end

    if @lighthouse.save
      redirect_to vendor_url, notice: 'Lighthouse created successfully.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    # Check if a new image is provided and handle it
    if params[:lighthouse][:image].present?
      uploaded_file = params[:lighthouse][:image]
      filename = "#{SecureRandom.hex}_#{uploaded_file.original_filename}"
      filepath = Rails.public_path.join('uploads', filename)

      File.binwrite(filepath, uploaded_file.read)

      # Update the image_url field
      @lighthouse.image_url = filename
    end

    # Proceed with updating the lighthouse record
    if @lighthouse.update(lighthouse_params)
      redirect_to vendor_url, notice: 'Lighthouse updated successfully.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @lighthouse.destroy
    redirect_to vendor_url, notice: 'Lighthouse deleted.'
  end

  private

  def set_lighthouse
    @lighthouse = current_vendor.lighthouses.find_by(id: params[:id])
    return if @lighthouse

    redirect_to vendor_url, alert: 'You do not have permission to access this lighthouse.'
  end

  def lighthouse_params
    params.require(:lighthouse).permit(
      :name, :address, :power_source, :beacon_range, :height, :price, :description,
      :living_quarters, :foghorn_equiptted, :registered_for_hunt
    )
  end
end
