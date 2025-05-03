class VisitController < ApplicationController
  before_action :authenticate_user!
  before_action :find_lighthouse, only: [:declare, :create]
  

  def declare
    @visit = Visit.new(lighthouse: @lighthouse, user: current_user)
  end
  
  def create
    @visit = Visit.new(visit_params)
    @visit.user = current_user
    @visit.lighthouse = @lighthouse

    if @visit.save
      flash[:notice] = "Visit declared successfully!"
      redirect_to view_registered_path
    else
      flash[:alert] = "Error declaring visit}"
      redirect_to declare_visit_path(@lighthouse.id)
    end
  end

  private

  def find_lighthouse
    @lighthouse = Lighthouse.find(params[:id])
  end

  def visit_params
    params.require(:visit).permit(:remarks, :image)
  end
end
