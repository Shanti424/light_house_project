class VisitController < ApplicationController
  before_action :authenticate_user!
  before_action :find_lighthouse, only: [:declare, :create]

  # Getting declare page
  def declare
    @visit = Visit.new(lighthouse: @lighthouse, user: current_user)
  end

  # Declaring visit
  def create
    @visit = Visit.new(visit_params)
    @visit.user = current_user
    @visit.lighthouse = @lighthouse

    # Initialize counts
    visit_count = 0
    image_count = 0

    # Increment counts based on conditions
    if @visit.remarks.present?
      visit_count += 1
    end

    if @visit.image.attached?
      image_count += 1
    end

    if @visit.save
      # Update visit and image counts after save
      @visit.update_columns(visit_count: visit_count, image_count: image_count)
      flash[:notice] = "Visit declared successfully!"
      redirect_to view_registered_path
    else
      flash[:alert] = "Error declaring visit: Must provide remark and image"
      redirect_to view_registered_path(@lighthouse.id)
    end
  end

  # Leaderboard page
  def leaderboard
    @leaderboard = User.joins(:visits)
                       .select('users.id, users.email, SUM(visits.visit_count) AS total_visits, SUM(visits.image_count) AS total_images')
                       .group('users.id, users.email')
                       .order('total_visits DESC, total_images DESC')
  end

  # To get images uploaded by user
  def user_images
    @user = User.find(params[:user_id])
    @images = @user.visits.includes(image_attachment: :blob) # Fetch associated images via ActiveStorage
    render :user_images
  end

  private

  def find_lighthouse
    @lighthouse = Lighthouse.find(params[:id])
  end

  def visit_params
    params.require(:visit).permit(:remarks, :image)
  end
end
