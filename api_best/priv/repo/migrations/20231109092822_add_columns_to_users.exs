defmodule ApiBest.Repo.Migrations.AddColumnsToUsers do
  use Ecto.Migration

  def change do
    alter table(:users) do
      add :job, :string
      add :adress, :string
      add :city, :string
      add :postal_code, :string
      add :firstname, :string
      add :lastname, :string
      add :role, :string
    end
  end
end
