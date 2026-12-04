defmodule ApiBestWeb.UserSessionController do
  use ApiBestWeb, :controller

  alias ApiBest.Users
  alias ApiBestWeb.UserAuth

  def new(conn, _params) do
    render(conn, :new, error_message: nil)
  end

  def create(conn, %{"user" => user_params}) do
    conn = fetch_session(conn)
    conn = fetch_flash(conn)

    with %{"email" => email, "password" => password} <- user_params,
         user when not is_nil(user) <- Users.get_user_by_email_and_password(email, password),
         # Supposez que vous avez une fonction pour générer l'accessToken
         accessToken when not is_nil(accessToken) <- Users.generate_access_token(user) do
      # Renvoyez la réponse avec l'accessToken
      conn
      |> put_session(:user_token, accessToken)
      |> json(%{accessToken: accessToken})
    else
      _ ->
        conn
        |> put_flash(:error, "Invalid email or password")
        |> send_resp(401, "Invalid email or password")
    end
  end

  def delete(conn, _params) do
    conn = fetch_session(conn) # Chargez la session ici également
    conn = fetch_flash(conn)   # Chargez le flash

    conn
    |> put_flash(:info, "Logged out successfully.")
    |> UserAuth.log_out_user()
  end

end
