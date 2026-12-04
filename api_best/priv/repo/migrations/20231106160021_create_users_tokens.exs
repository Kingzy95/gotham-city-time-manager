defmodule ApiBest.Repo.Migrations.CreateUserTokens do
  use Ecto.Migration

  def change do
    create table(:users_tokens) do
      add :token, :binary
      add :context, :string
      add :sent_to, :string
      add :user_id, references(:users, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:users_tokens, [:user_id])
    create index(:users_tokens, [:token, :context], unique: true)
  end
end
