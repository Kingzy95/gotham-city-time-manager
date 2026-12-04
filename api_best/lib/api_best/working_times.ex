defmodule ApiBest.WorkingTimes do
  @moduledoc """
  The WorkingTimes context.
  """

  import Ecto.Query, warn: false
  alias ApiBest.Repo
  alias ApiBest.WorkingTimes.WorkingTime

  def list_workingtimes_for_user(user_id) do
    # Ici, j'ai supposé que vous allez filtrer en fonction de l'utilisateur, de la date de début et de fin.
    # Ajustez cette fonction selon vos besoins.
    Repo.all(from wt in WorkingTime, where: wt.user_id == ^user_id )
  end

  def list_working_times() do
    Repo.all(WorkingTime)
  end

  def get_working_times_by_user(user_id) do
    query = from wt in WorkingTime, where: wt.user_id == ^user_id
    Repo.all(query)
  end

  # def get_workingtimes_user!(user_id) do
  #   Repo.all(from(c in WorkingTime, where: c.user_id == ^user_id))
  # end

  def get_workingtime!(id), do: Repo.get!(WorkingTime, id)

  def get_workingtime_by(params), do: Repo.get_by(WorkingTime, params)

  def create_workingtime(user_id, attrs) do
    attrs_with_user = Map.put(attrs, "user_id", user_id)
    %WorkingTime{}
    |> WorkingTime.changeset(attrs_with_user)
    |> Repo.insert()
  end

  def update_workingtime(%WorkingTime{} = working_time, attrs) do
    working_time
    |> WorkingTime.changeset(attrs)
    |> Repo.update()
  end

  def delete_working_time(%WorkingTime{} = working_time) do
    Repo.delete(working_time)
  end

  def change_workingtime(%WorkingTime{} = working_time, attrs \\ %{}) do
    WorkingTime.changeset(working_time, attrs)
  end
end
