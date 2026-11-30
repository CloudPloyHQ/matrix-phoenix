defmodule MatrixPhoenixWeb.Router do
  use MatrixPhoenixWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {MatrixPhoenixWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", MatrixPhoenixWeb do
    pipe_through :browser

    get "/", PageController, :home
  end

  scope "/", MatrixPhoenixWeb do
    pipe_through :api

    get "/health", MatrixController, :health
    get "/db", MatrixController, :db
  end

  # Other scopes may use custom stacks.
  # scope "/api", MatrixPhoenixWeb do
  #   pipe_through :api
  # end
end
