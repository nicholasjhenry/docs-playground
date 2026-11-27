defmodule EuRent.Pricing do
  @moduledoc """
  Quotes the price of a rental.

  ## Overview

  The price of a rental is the daily rate of its car group, multiplied by its
  rental days. Every amount is an integer number of euro cents.

  ## Examples

      iex> {:ok, rental} = EuRent.Rentals.book(:compact, ~D[2027-03-01], ~D[2027-03-08])
      iex> EuRent.Pricing.quote_rental(rental).total
      31500

  ## Related Modules

  - `EuRent.Pricing.Quote` - The quote that `quote_rental/1` returns
  - `EuRent.Rentals` - Books the rental to quote
  """
  @moduledoc audience: :public

  alias EuRent.Pricing.Quote
  alias EuRent.Pricing.RateTable
  alias EuRent.Rentals.Rental

  @doc """
  Quotes the price of `rental`.

  ## Parameters

  - `rental` - A rental that `EuRent.Rentals.book/3` returned

  ## Returns

  A `EuRent.Pricing.Quote` with the rental days, the daily rate, and the total.

  ## Examples

      iex> {:ok, rental} = EuRent.Rentals.book(:economy, ~D[2027-03-01], ~D[2027-03-04])
      iex> EuRent.Pricing.quote_rental(rental)
      %EuRent.Pricing.Quote{rental_days: 3, daily_rate: 3500, total: 10500}
  """
  @doc section: :quoting
  @spec quote_rental(Rental.t()) :: Quote.t()
  def quote_rental(%Rental{} = rental) do
    rental_days = Rental.rental_days(rental)
    daily_rate = RateTable.daily_rate(rental.car_group)

    %Quote{rental_days: rental_days, daily_rate: daily_rate, total: rental_days * daily_rate}
  end
end
