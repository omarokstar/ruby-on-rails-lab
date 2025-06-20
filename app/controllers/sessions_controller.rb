class SessionsController < ApplicationController
  def new
  end

  def login
    user = User.find_by(email: params[:email])
    if user
      session[:user_id] = user.id
      redirect_to root_path, notice: "Logged in successfully."
    else
      flash.now[:alert] = "Invalid email."
      render :new
    end
  end

  def logout
    session[:user_id] = nil
    redirect_to login_path, notice: "Logged out."
  end
end
