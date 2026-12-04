defmodule ApiBestWeb.UserResetPasswordController do
  use ApiBestWeb, :controller

  alias ApiBest.Users

  plug :get_user_by_reset_password_token when action in [:edit, :update]

  # La méthode new n'est généralement pas nécessaire pour les API

  def create(conn, %{"user" => %{"email" => email}}) do
    if user = Users.get_user_by_email(email) do
      Users.deliver_user_reset_password_instructions(
        user,
        &reset_password_url(conn, &1) # Assurez-vous que cette fonction renvoie l'URL correcte.
      )
    end

    # Réponse JSON pour indiquer que l'email a été traité
    json(conn, %{message: "If your email is in our system, you will receive instructions to reset your password shortly."})
  end

  # Les méthodes d'édition ne sont pas typiquement utilisées dans les API REST pour les opérations de réinitialisation de mot de passe

  def update(conn, %{"user" => user_params}) do
    case Users.reset_user_password(conn.assigns.user, user_params) do
      {:ok, _} ->
        # Réponse de succès avec un message JSON
        json(conn, %{message: "Password reset successfully."})

      {:error, changeset} ->
        # Réponse d'erreur avec les erreurs de changeset
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset})
    end
  end

  defp get_user_by_reset_password_token(conn, _opts) do
    %{"token" => token} = conn.params

    case Users.get_user_by_reset_password_token(token) do
      nil ->
        # Réponse d'erreur si le jeton est invalide ou a expiré
        conn
        |> put_status(:not_found)
        |> json(%{error: "Reset password link is invalid or it has expired."})
        |> halt()

      user ->
        assign(conn, :user, user)
        assign(conn, :token, token)
    end
  end

  defp reset_password_url(conn, token) do
    ApiBestWeb.Router.Helpers.user_reset_password_url(conn, :edit, token)
  end

end
