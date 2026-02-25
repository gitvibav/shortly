Rails.application.configure do
  config.middleware.use Rack::Attack
end

class Rack::Attack
  throttle("limit redirects per ip", limit: 100, period: 1.minute) do |req|
    req.ip if req.path =~ /^\/[a-zA-Z0-9]+$/
  end
end
