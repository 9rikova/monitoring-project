# frozen_string_literal: true

class MetricsAuth
  def initialize(app)
    @app = app
  end

  def call(env)
    request = Rack::Request.new(env)
    expected = ENV["METRICS_TOKEN"]

    if request.path == "/metrics"
      token = request.get_header("HTTP_AUTHORIZATION")&.sub(/^Bearer /, "")
      unless token == expected
        return [401, { "Content-Type" => "text/plain" }, ["Unauthorized\n"]]
      end
    end

    @app.call(env)
  end
end
