defmodule MatrixPhoenix.Repo.Migrations.CreateVisits do
  use Ecto.Migration

  def change do
    create table(:visits) do
      add :inserted_at, :utc_datetime, null: false
    end
  end
end
