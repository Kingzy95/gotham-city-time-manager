defmodule ApiBestWeb.UserJSON do
  alias ApiBest.Users.User

  @doc """
  Renders a list of users.
  """
  def index(%{users: users}) do
    %{data: for(user <- users, do: data(user))}
  end

  @doc """
  Renders a single user.
  """
  def show(%{user: user}) do
    %{data: data(user)}
  end

  defp data(%User{} = user) do
    %{
      id: user.id,
      username: user.username,
      email: user.email,
      job: user.job,
      adress: user.adress,
      city: user.city,
      postal_code: user.postal_code,
      firstname: user.firstname,
      lastname: user.lastname,
      role: user.role,
    }
  end
end
