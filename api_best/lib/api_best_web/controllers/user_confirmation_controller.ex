defmodule ApiBestWeb.UserConfirmationController do
  use ApiBestWeb, :controller

  alias ApiBest.Users

  # L'action new pourrait ne pas être nécessaire pour une API
  # car la confirmation est généralement initiée via un lien dans un email

  def create(conn, %{"user" => %{"email" => email}}) do
    if user = Users.get_user_by_email(email) do
      Users.deliver_user_confirmation_instructions(
        user,
        &confirmation_url(conn, &1) # Assurez-vous que cette fonction existe et renvoie l'URL de confirmation correcte.
      )
    end

    # Réponse JSON standard pour dire que les instructions ont été envoyées si l'email existe
    conn
    |> put_status(:ok)
    |> json(%{message: "If your email is in our system and it has not been confirmed yet, you will receive an email with instructions shortly."})
  end

  # Pour les méthodes d'édition et de mise à jour, vous pouvez choisir de ne pas les implémenter car elles ne sont pas typiques des API REST.

  def update(conn, %{"token" => token}) do
    case Users.confirm_user(token) do
      {:ok, _} ->
        # Répond avec un statut 200 et un message JSON
        conn
        |> put_status(:ok)
        |> json(%{message: "User confirmed successfully."})

      :error ->
        # Répond avec un statut 401 ou 400 et un message d'erreur JSON
        conn
        |> put_status(:unauthorized)
        |> json(%{error: "User confirmation link is invalid or it has expired."})
    end
  end

  def confirmation_url(conn, token) do
    ApiBestWeb.Router.Helpers.user_confirmation_url(conn, :confirm, token)
  end

end
