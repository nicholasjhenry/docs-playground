defmodule EuRent.Rentals.Rental do
  @moduledoc """
  A booked rental of a car in one car group, for one rental period.

  `EuRent.Rentals.book/3` builds a rental. A rental it returns has a known car
  group and a rental period of 1 to 90 days.

  ## Examples

      iex> {:ok, rental} = EuRent.Rentals.book(:economy, ~D[2027-03-01], ~D[2027-03-04])
      iex> EuRent.Rentals.Rental.rental_days(rental)
      3
  """
  @moduledoc audience: :public

  @enforce_keys [:car_group, :pick_up_date, :return_date]
  defstruct [:car_group, :pick_up_date, :return_date]

  @typedoc "A car group that EU-Rent rents cars from."
  @type car_group :: :economy | :compact | :full_size

  @type t :: %__MODULE__{
          car_group: car_group(),
          pick_up_date: Date.t(),
          return_date: Date.t()
        }

  @doc """
  Returns the number of days from the pick-up date to the return date.

  ## Examples

      iex> rental = %EuRent.Rentals.Rental{
      ...>   car_group: :compact,
      ...>   pick_up_date: ~D[2027-03-01],
      ...>   return_date: ~D[2027-03-08]
      ...> }
      iex> EuRent.Rentals.Rental.rental_days(rental)
      7
  """
  @doc unit: :days
  @spec rental_days(t()) :: pos_integer()
  def rental_days(%__MODULE__{pick_up_date: pick_up_date, return_date: return_date}) do
    Date.diff(return_date, pick_up_date)
  end
end
