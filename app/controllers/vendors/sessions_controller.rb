class Vendors::SessionsController < Devise::SessionsController
  def create
    # Ensure user is logged out if they are logged in
    sign_out(:user) if user_signed_in?

    super do |resource|
      # Redirect only if vendor is successfully signed in
      redirect_to vendor_path and return if resource.persisted?
    end
  end
end
