defmodule ApiBest.Repo.Migrations.AuthenticationUsers do
  use Ecto.Migration

  def change do
    alter table(:users) do
      add :hashed_password, :string
      add :confirmed_at, :naive_datetime
    end
  end
end
