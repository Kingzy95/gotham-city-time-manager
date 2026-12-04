defmodule ApiBestWeb.UserRegistrationController do
  use ApiBestWeb, :controller

  alias ApiBest.Users
  #alias ApiBest.Users.User

  # Pas besoin de l'action new si vous créez des utilisateurs via une API

  def create(conn, %{"user" => user_params}) do
    case Users.register_user(user_params) do
      {:ok, user} ->
        # Utilisateur créé avec succès, retourner l'utilisateur ou un message de succès
        conn
        |> put_status(:created)
        |> render("show.json", user: user)
      {:error, changeset} ->
        # Échec de la création de l'utilisateur, retourner les erreurs du changeset
        conn
        |> put_status(:unprocessable_entity)
        |> render("error.json", changeset: changeset)
    end
  end


end
