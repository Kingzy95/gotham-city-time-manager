defmodule ApiBest.ClocksFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `ApiBest.Clocks` context.
  """

  @doc """
  Generate a clock.
  """
  def clock_fixture(attrs \\ %{}) do
    {:ok, clock} =
      attrs
      |> Enum.into(%{
        status: true,
        time: ~N[2023-10-22 21:18:00]
      })
      |> ApiBest.Clocks.create_clock()

    clock
  end

  @doc """
  Generate a clock.
  """
  def clock_fixture(attrs \\ %{}) do
    {:ok, clock} =
      attrs
      |> Enum.into(%{
        status: true,
        time: ~N[2023-10-22 21:20:00]
      })
      |> ApiBest.Clocks.create_clock()

    clock
  end
end
