class LighthouseController < ApplicationController
    def index
        @lighthouses = Lighthouse.all
        render :index
      end
    
    def search
        @lighthouses = lighthouse.where("name LIKE ? OR location LIKE ?", "%#{params[:query]}%", "%#{params[:query]}%")
        render :index
    end
end
