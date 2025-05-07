class Users::SessionsController < Devise::SessionsController
  def create
    # Ensure vendor is logged out if they are logged in
    sign_out(:vendor) if vendor_signed_in?

    super do |resource|
      # Redirect only if user is successfully signed in
      redirect_to home_path and return if resource.persisted?
    end
  end
end
