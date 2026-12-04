# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     ApiBest.Repo.insert!(%ApiBest.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

#alias ApiBest.Users.User
#alias ApiBest.Repo
#
#admin_attrs = %{
#  username: "administrator",
#  email: "admin@example.com",
#  password: "securepassword",
#  role: "admin"
#}
#
#%User{}
#|> User.registration_changeset(admin_attrs)
#|> Repo.insert!()
