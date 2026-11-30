defmodule MatrixPhoenixWeb.PageController do
  use MatrixPhoenixWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
