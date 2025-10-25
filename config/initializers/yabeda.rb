require "yabeda"
require "yabeda/prometheus"

Prometheus::Client.config.data_store = Prometheus::Client::DataStores::DirectFileStore.new(dir: '/app/tmp/prometheus_store')

Yabeda.configure do
  group :payments_and_orders do
    counter :users_registered_total, comment: 'User registered'
    gauge :active_users, comment: 'Active users count'

    counter :orders_total, tags: %i[status], comment: 'Orders count'

    counter :money_total, tags: %i[status], comment: 'Money earned'
  end
end