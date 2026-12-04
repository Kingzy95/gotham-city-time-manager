defmodule ApiBestWeb.WorkingTimeController do
  use ApiBestWeb, :controller

  alias ApiBest.WorkingTimes
  alias ApiBest.WorkingTimes.WorkingTime

  action_fallback ApiBestWeb.FallbackController

  def index(conn, _params) do
    working_times = WorkingTimes.list_working_times()
    render(conn, :index, working_times: working_times)
  end

  def get_working_times_by_user(conn, %{"userId" => user_id}) do
    working_times = WorkingTimes.get_working_times_by_user(user_id)
    render(conn, :index, working_times: working_times)
  end

  def create(conn, %{"userId" => user_id, "workingtime" => workingtime_params}) do
    with {:ok, %WorkingTime{} = working_time} <- WorkingTimes.create_workingtime(user_id, workingtime_params) do
      conn
      |> put_status(:created)
      # |> put_resp_header("location", ~p"/api/workingTime/#{user_id}/#{working_time.id}")
      |> render(:show, working_time: working_time)
    end
  end

  def update(conn, %{"id" => id, "workingtime" => workingtime_params}) do
    working_time = WorkingTimes.get_workingtime!(id)

    with {:ok, %WorkingTime{} = working_time} <- WorkingTimes.update_workingtime(working_time, workingtime_params) do
      render(conn, :show, working_time: working_time)
    end
  end

  def delete_working_times_by_user(conn, %{"userId" => user_id, "id" => id}) do
    working_time = WorkingTimes.get_workingtime_by([user_id: user_id, id: id])
    if working_time == nil do
      conn = Plug.Conn.put_status(conn, :not_found)
      json(conn, %{ message: "Not found" })
    else
      WorkingTimes.delete_working_time(working_time)
      send_resp(conn, :no_content, "")
    end
  end
end
