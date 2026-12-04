defmodule :"Elixir.ApiBest.Repo.Migrations.Migration-10-11-23-insert-role-user" do
  use Ecto.Migration

  def change do
    alter table(:users) do
      modify :role, :string, default: "user"
    end

    execute("UPDATE users SET role = 'user'")
  end
end
