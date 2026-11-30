defmodule MatrixPhoenix.Repo do
  use Ecto.Repo,
    otp_app: :matrix_phoenix,
    adapter: Ecto.Adapters.Postgres
end
