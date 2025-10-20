module Api
    module V1
      class HealthController < ApplicationController
        # No auth needed for health check
  
        def show
          render json: {
            status: 'healthy',
            message: 'Furniture Store API v1 is up and running!',
            version: '1.0.0',
            timestamp: Time.current.iso8601,
            endpoints: {
              products: '/api/v1/products',
              users: '/api/v1/users',
              carts: '/api/v1/carts',
              orders: '/api/v1/orders'
            }
          }, status: :ok
        end
      end
    end
  end