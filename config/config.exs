import Config

config :changeling, port: 4000

import_config "#{config_env()}.exs"
