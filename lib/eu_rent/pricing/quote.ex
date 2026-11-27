defmodule EuRent.Pricing.Quote do
  @moduledoc """
  The quoted price of a rental.

  `EuRent.Pricing.quote_rental/1` builds a quote. Every amount is an integer
  number of euro cents, so `4500` is 45.00 EUR.
  """
  @moduledoc audience: :public

  @enforce_keys [:rental_days, :daily_rate, :total]
  defstruct [:rental_days, :daily_rate, :total]

  @type t :: %__MODULE__{
          rental_days: pos_integer(),
          daily_rate: pos_integer(),
          total: pos_integer()
        }
end
