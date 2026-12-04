defmodule :"Elixir.ApiBest.Repo.Migrations.Migration-user-delete-cascade" do
  use Ecto.Migration

  # Migration pour pourvoir delete en cascade sur un user
  def change do
    execute("ALTER TABLE users_tokens DROP CONSTRAINT IF EXISTS users_tokens_user_id_fkey;")
    alter table(:users_tokens) do
      modify(:user_id, references(:users, on_delete: :delete_all))
    end

    execute("ALTER TABLE clocks DROP CONSTRAINT IF EXISTS clocks_user_id_fkey;")
    alter table(:clocks) do
      modify(:user_id, references(:users, on_delete: :delete_all))
    end

    execute("ALTER TABLE workingtimes DROP CONSTRAINT IF EXISTS workingtimes_user_id_fkey;")
    alter table(:workingtimes) do
      modify(:user_id, references(:users, on_delete: :delete_all))
    end
  end
end
