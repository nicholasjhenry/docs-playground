defmodule EuRent.Rentals do
  @moduledoc """
  Books rentals of EU-Rent cars.

  ## Overview

  A rental reserves a car of one car group for a rental period. `book/3`
  checks the car group and the rental period, and returns the rental or the
  reason it was refused.

  ## Examples

      iex> {:ok, rental} = EuRent.Rentals.book(:compact, ~D[2027-03-01], ~D[2027-03-08])
      iex> rental.car_group
      :compact

  ## Related Modules

  - `EuRent.Rentals.Rental` - The rental that `book/3` returns
  - `EuRent.Pricing` - Quotes the price of a rental
  """
  @moduledoc audience: :public

  alias EuRent.Rentals.CarGroup
  alias EuRent.Rentals.Rental
  alias EuRent.Rentals.RentalPeriod

  @typedoc "The reason a booking was refused."
  @type booking_error :: :unknown_car_group | :return_not_after_pick_up | :rental_too_long

  @doc """
  Books a rental of a car in `car_group`, from `pick_up_date` to `return_date`.

  ## Parameters

  - `car_group` - The car group to reserve: `:economy`, `:compact`, or `:full_size`
  - `pick_up_date` - The date the renter picks up the car
  - `return_date` - The date the renter returns the car, 1 to 90 days after `pick_up_date`

  ## Returns

  - `{:ok, rental}` - The rental is booked
  - `{:error, :unknown_car_group}` - `car_group` is not an EU-Rent car group
  - `{:error, :return_not_after_pick_up}` - `return_date` is on or before `pick_up_date`
  - `{:error, :rental_too_long}` - The rental period is longer than 90 days

  ## Examples

      iex> EuRent.Rentals.book(:compact, ~D[2027-03-01], ~D[2027-03-08])
      {:ok,
       %EuRent.Rentals.Rental{
         car_group: :compact,
         pick_up_date: ~D[2027-03-01],
         return_date: ~D[2027-03-08]
       }}

      iex> EuRent.Rentals.book(:limousine, ~D[2027-03-01], ~D[2027-03-08])
      {:error, :unknown_car_group}

      iex> EuRent.Rentals.book(:compact, ~D[2027-03-08], ~D[2027-03-01])
      {:error, :return_not_after_pick_up}

      iex> EuRent.Rentals.book(:compact, ~D[2027-03-01], ~D[2027-09-01])
      {:error, :rental_too_long}
  """
  @doc section: :booking
  @spec book(atom(), Date.t(), Date.t()) :: {:ok, Rental.t()} | {:error, booking_error()}
  def book(car_group, %Date{} = pick_up_date, %Date{} = return_date) when is_atom(car_group) do
    with :ok <- CarGroup.validate(car_group),
         :ok <- RentalPeriod.validate(pick_up_date, return_date) do
      {:ok, %Rental{car_group: car_group, pick_up_date: pick_up_date, return_date: return_date}}
    end
  end
end
