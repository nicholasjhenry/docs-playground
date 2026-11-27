defmodule EuRent.Pricing.RateTable do
  @moduledoc """
  Holds the daily rate of each car group.

  Internal to the pricing component. The rates are fixed in this module, in
  euro cents.
  """

  @doc """
  Returns the daily rate of `car_group`, in euro cents.

  ## Examples

      iex> EuRent.Pricing.RateTable.daily_rate(:compact)
      4500
  """
  @doc section: :lookup, unit: :euro_cents
  @spec daily_rate(EuRent.Rentals.Rental.car_group()) :: pos_integer()
  def daily_rate(:economy), do: 3500
  def daily_rate(:compact), do: 4500
  def daily_rate(:full_size), do: 6500
end
