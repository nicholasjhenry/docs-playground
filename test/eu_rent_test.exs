defmodule EuRentTest do
  use ExUnit.Case, async: true

  doctest EuRent.Rentals
  doctest EuRent.Rentals.Rental
  doctest EuRent.Rentals.CarGroup
  doctest EuRent.Rentals.RentalPeriod
  doctest EuRent.Pricing
  doctest EuRent.Pricing.RateTable

  test "every car group has a daily rate" do
    for car_group <- EuRent.Rentals.CarGroup.all() do
      assert EuRent.Pricing.RateTable.daily_rate(car_group) > 0
    end
  end
end
