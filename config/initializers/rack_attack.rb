class Rack::Attack
  throttle('req/ip', limit: ENV.fetch('RACK_ATTACK_LIMIT', 60).to_i, period: 60) do |req|
    req.ip
  end
end
Rails.application.config.middleware.use Rack::Attack
