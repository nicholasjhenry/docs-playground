defmodule EuRent.Rentals.RentalPeriod do
  @moduledoc """
  Checks the rental period of a booking.

  Internal to the rentals component. A rental period runs from the pick-up
  date to the return date, and lasts 1 to `maximum_rental_days/0` days.
  """

  @doc """
  Returns the longest rental period EU-Rent accepts, in days.

  ## Examples

      iex> EuRent.Rentals.RentalPeriod.maximum_rental_days()
      90
  """
  @doc section: :lookup, unit: :days
  @spec maximum_rental_days() :: pos_integer()
  def maximum_rental_days, do: 90

  @doc """
  Checks that the period from `pick_up_date` to `return_date` can be booked.

  ## Examples

      iex> EuRent.Rentals.RentalPeriod.validate(~D[2027-03-01], ~D[2027-03-08])
      :ok

      iex> EuRent.Rentals.RentalPeriod.validate(~D[2027-03-01], ~D[2027-03-01])
      {:error, :return_not_after_pick_up}

      iex> EuRent.Rentals.RentalPeriod.validate(~D[2027-03-01], ~D[2027-05-31])
      {:error, :rental_too_long}
  """
  @spec validate(Date.t(), Date.t()) ::
          :ok | {:error, :return_not_after_pick_up | :rental_too_long}
  def validate(%Date{} = pick_up_date, %Date{} = return_date) do
    rental_days = Date.diff(return_date, pick_up_date)

    cond do
      rental_days < 1 -> {:error, :return_not_after_pick_up}
      rental_days > maximum_rental_days() -> {:error, :rental_too_long}
      true -> :ok
    end
  end
end
