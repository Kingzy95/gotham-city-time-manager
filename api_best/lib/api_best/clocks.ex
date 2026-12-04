defmodule ApiBest.Clocks do

  import Ecto.Query
  alias ApiBest.Repo
  alias ApiBest.Clocks.Clock

  # Fonctions pour récupérer les clocks

  def list_clocks, do: Repo.all(Clock)

  def get_clock!(id), do: Repo.get!(Clock, id)

  def get_clock_user!(user_id) do
    Repo.all(from(c in Clock, where: c.user_id == ^user_id))
  end

  # Fonctions pour manipuler les clocks

  def create_clock(attrs \\ %{}) do
    %Clock{}
    |> Clock.changeset(attrs)
    |> Repo.insert()
  end

  def update_clock(%Clock{} = clock, attrs) do
    clock
    |> Clock.changeset(attrs)
    |> Repo.update()
  end

  def delete_clock(%Clock{} = clock), do: Repo.delete(clock)

  # Cette fonction retourne un changeset, ce qui peut être utile dans le controller pour des validations sans persistence
  def change_clock(%Clock{} = clock, attrs \\ %{}), do: Clock.changeset(clock, attrs)
end
