module Api
    module V1
      class SessionsController < ApplicationController
        # No auth for login
  
        def create
          user = User.find_by(email: params[:user][:email])
          if user&.authenticate(params[:user][:password])
            render json: { user: user, token: user.generate_jwt }, status: :created
          else
            render json: { errors: { email: 'Invalid email or password' } }, status: :unauthorized
          end
        end
  
        private
  
        def user_params
          params.require(:user).permit(:email, :password)
        end
      end
    end
  end