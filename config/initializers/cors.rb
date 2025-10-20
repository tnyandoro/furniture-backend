Rails.application.config.middleware.insert_before 0, Rack::Cors do
    allow do
      origins 'localhost:5173', '127.0.0.1:5173', 'your-deployed-frontend.com'  # Vite dev/prod
  
      resource '*',  # All routes (or '/api/v1/*' for stricter)
        headers: :any,  # Allow Authorization, Content-Type
        methods: [:get, :post, :put, :patch, :delete, :options, :head],
        credentials: true  # Allow cookies/tokens if needed
    end
  end