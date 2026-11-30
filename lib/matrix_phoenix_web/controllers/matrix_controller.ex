defmodule MatrixPhoenixWeb.MatrixController do
  use MatrixPhoenixWeb, :controller

  alias MatrixPhoenix.Repo

  def health(conn, _params), do: text(conn, "ok")

  def db(conn, _params) do
    Ecto.Adapters.SQL.query!(Repo, "INSERT INTO visits (inserted_at) VALUES (now())")
    %{rows: [[count]]} = Ecto.Adapters.SQL.query!(Repo, "SELECT count(*) FROM visits")
    text(conn, "visits=#{count} engine=postgres")
  end
end
