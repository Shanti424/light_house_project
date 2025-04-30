class LighthouseController < ApplicationController
    before_action :authenticate_user!

    def index
      @lighthouses = Lighthouse.where(sold: false)

      
        # Filtering by power source
        if params[:power_source].present?
          @lighthouses = @lighthouses.where(power_source: params[:power_source])
        end
      
        # Sorting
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
      @lighthouses = Lighthouse.where("name ILIKE ?", "%#{query}%")
      render :index
    end

    def show
      @lighthouse = Lighthouse.find(params[:id])
    end

    def detail 
      @lighthouse = Lighthouse.find(params[:id])
      render :detail
    end
    


  end
