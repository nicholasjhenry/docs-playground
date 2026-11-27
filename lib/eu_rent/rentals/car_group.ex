defmodule EuRent.Rentals.CarGroup do
  @moduledoc """
  Knows which car groups EU-Rent rents cars from.

  Internal to the rentals component. `EuRent.Rentals.book/3` calls it to
  refuse a booking for an unknown car group.
  """

  @doc """
  Returns every EU-Rent car group, from the lowest daily rate to the highest.

  ## Examples

      iex> EuRent.Rentals.CarGroup.all()
      [:economy, :compact, :full_size]
  """
  @doc section: :lookup
  @spec all() :: [EuRent.Rentals.Rental.car_group()]
  def all, do: [:economy, :compact, :full_size]

  @doc """
  Checks that `car_group` is an EU-Rent car group.

  ## Examples

      iex> EuRent.Rentals.CarGroup.validate(:compact)
      :ok

      iex> EuRent.Rentals.CarGroup.validate(:limousine)
      {:error, :unknown_car_group}
  """
  @spec validate(atom()) :: :ok | {:error, :unknown_car_group}
  def validate(car_group) when is_atom(car_group) do
    if car_group in all(), do: :ok, else: {:error, :unknown_car_group}
  end
end
