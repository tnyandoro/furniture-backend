class ApplicationController < ActionController::API
  # Add global helpers here later, e.g., rescue_from for errors
  rescue_from ActiveRecord::RecordNotFound, with: :not_found

  private

  def not_found
    render json: { error: 'Not found' }, status: :not_found
  end

  # Auth stub—expand with JWT gem later
  def current_user
    # For now, assume from token; placeholder
    @current_user ||= User.find_by(id: session[:user_id])  # Or from headers['Authorization']
  end

  def authenticate_user!
    render json: { error: 'Unauthorized' }, status: :unauthorized unless current_user
  end
end