defmodule ApiBestWeb.UserSettingsController do
  use ApiBestWeb, :controller

  alias ApiBest.Users

  plug :authorize_user

  # La méthode `edit` n'est pas nécessaire dans une API.

  def update(conn, %{"action" => "update_email"} = params) do
    %{"current_password" => password, "user" => user_params} = params
    user = conn.assigns.current_user

    case Users.apply_user_email(user, password, user_params) do
      {:ok, applied_user} ->
        Users.deliver_user_update_email_instructions(
          applied_user,
          user.email,
          &url(~p"/api/users/settings/confirm_email/#{&1}")
        )

        json(conn, %{message: "A link to confirm your email change has been sent to the new address."})

      {:error, changeset} ->
        json(conn, %{errors: changeset.errors})
    end
  end

  def update(conn, %{"action" => "update_password"} = params) do
    %{"current_password" => password, "user" => user_params} = params
    user = conn.assigns.current_user

    case Users.update_user_password(user, password, user_params) do
      {:ok, _user} ->
        json(conn, %{message: "Password updated successfully."})

      {:error, changeset} ->
        json(conn, %{errors: changeset.errors})
    end
  end

  def confirm_email(conn, %{"token" => token}) do
    case Users.update_user_email(conn.assigns.current_user, token) do
      :ok ->
        json(conn, %{message: "Email changed successfully."})

      :error ->
        json(conn, %{error: "Email change link is invalid or it has expired."})
    end
  end

  # Un plug pour autoriser l'utilisateur avant de traiter les paramètres de l'utilisateur.
  defp authorize_user(conn, _opts) do
    if conn.assigns[:current_user], do: conn, else: unauth_response(conn)
  end

  # Une réponse d'erreur standard pour les utilisateurs non autorisés
  defp unauth_response(conn) do
    conn
    |> put_status(:unauthorized)
    |> json(%{error: "Unauthorized"})
    |> halt()
  end
end
