class LighthouseController < ApplicationController
    before_action :authenticate_user!

    def index
        @lighthouses = Lighthouse.all
        render :index
      end
    
    def search
        @lighthouses = lighthouse.where("name LIKE ? OR location LIKE ?", "%#{params[:query]}%", "%#{params[:query]}%")
        render :index
    end
    def search
        query = params[:query]
        @lighthouses = Lighthouse.where("name ILIKE ? OR description ILIKE ?", "%#{query}%", "%#{query}%")
        render :index
      end
end
