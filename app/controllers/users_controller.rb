class UsersController < ApplicationController
  before_action :set_user, only: [:show]

  def create
    user = User.new(user_params)
    if user.save
      render json: { user: user, token: user.generate_jwt }, status: :created  # Add JWT method to User model
    else
      render json: { errors: user.errors }, status: :unprocessable_entity
    end
  end

  def show
    render json: @user, include: :orders  # Include order history
  end

  private

  def set_user
    @user = current_user  # From auth
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end