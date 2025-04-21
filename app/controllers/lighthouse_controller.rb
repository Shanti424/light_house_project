class LighthouseController < ApplicationController
    def index
      @lighthouses = Lighthouse.all
  
      if params[:sort].present?
        case params[:sort]
        when 'price_asc'
          @lighthouses = Lighthouse.order(price: :asc)
        when 'price_desc'
          @lighthouses = Lighthouse.order(price: :desc)
        when 'name_asc'
          @lighthouses = Lighthouse.order(name: :asc)
        when 'name_desc'
          @lighthouses = Lighthouse.order(name: :desc)
        end
      end
  
      render :index
    end
  
    def search
      query = params[:query]
      @lighthouses = Lighthouse.where("name LIKE ? OR location LIKE ?", "%#{query}%", "%#{query}%")
      render :index
    end
  end
  