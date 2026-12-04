defmodule ApiBest.Clocks.Clock do
  use Ecto.Schema
  import Ecto.Changeset

  schema "clocks" do
    field :time, :time
    field :status, :boolean
    #field :user_id, :integer
    belongs_to :user, ApiBest.Users.User #, foreign_key: :user_id

    timestamps()
  end

  def changeset(clock = %__MODULE__{}, attrs) do
    attrs_with_time = case attrs["time"] do
      nil -> attrs
      time_string ->
        case Time.from_iso8601(time_string) do
          {:ok, time} -> Map.put(attrs, "time", time)
          {:error, _} -> attrs
        end
    end

    clock
    |> cast(attrs_with_time, [:time, :status, :user_id])
    |> validate_required([:time, :status, :user_id])
    |> foreign_key_constraint(:user_id)
  end
end
