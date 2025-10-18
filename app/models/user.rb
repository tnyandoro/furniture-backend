class User < ApplicationRecord
    has_secure_password
    has_one :cart, dependent: :destroy
    has_many :orders, dependent: :destroy
    validates :name, presence: true
    validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  
    # JWT token generation
    def generate_jwt
      payload = { user_id: id, exp: 24.hours.from_now.to_i }
      JWT.encode(payload, Rails.application.secret_key_base)
    end
  end