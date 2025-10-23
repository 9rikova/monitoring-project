require 'sidekiq'

Sidekiq.configure_client do |config|
  config.redis = {
    host: ENV['REDIS_HOST'],
    port: ENV['REDIS_PORT']
  }
end

Sidekiq.configure_server do |config|
  config.redis = {
    host: ENV['REDIS_HOST'],
    port: ENV['REDIS_PORT']
  }
  config.on(:startup) do
    yaml_config = YAML.load_file(File.expand_path('../sidekiq_scheduler.yml', __dir__))
    Sidekiq.schedule = yaml_config.dig('default') || {}
    SidekiqScheduler::Scheduler.instance.reload_schedule!
  end
end
