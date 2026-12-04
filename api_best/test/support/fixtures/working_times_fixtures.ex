defmodule ApiBest.WorkingTimesFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `ApiBest.WorkingTimes` context.
  """

  @doc """
  Generate a working_time.
  """
  def working_time_fixture(attrs \\ %{}) do
    {:ok, working_time} =
      attrs
      |> Enum.into(%{
        end: ~N[2023-10-22 21:18:00],
        start: ~N[2023-10-22 21:18:00]
      })
      |> ApiBest.WorkingTimes.create_working_time()

    working_time
  end

  @doc """
  Generate a working_time.
  """
  def working_time_fixture(attrs \\ %{}) do
    {:ok, working_time} =
      attrs
      |> Enum.into(%{
        end: ~N[2023-10-22 21:20:00],
        start: ~N[2023-10-22 21:20:00]
      })
      |> ApiBest.WorkingTimes.create_working_time()

    working_time
  end
end
