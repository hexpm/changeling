import Config

if port = System.get_env("PORT") do
  config :changeling, port: String.to_integer(port)
end
