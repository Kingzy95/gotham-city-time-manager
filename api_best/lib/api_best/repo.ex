defmodule ApiBest.Repo do
  use Ecto.Repo,
    otp_app: :api_best,
    adapter: Ecto.Adapters.Postgres
end
