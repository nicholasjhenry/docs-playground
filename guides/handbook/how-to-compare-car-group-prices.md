# How to compare the price of a rental across car groups

This guide quotes one rental period in every car group, so a renter can choose
a car group by its price.

## Prerequisites

- An `iex -S mix` session in the directory of the project.
- The pick-up date and the return date of the rental.

## Steps

1. Bind the pick-up date and the return date:

   ```elixir
   pick_up_date = ~D[2027-03-01]
   return_date = ~D[2027-03-08]
   ```

2. Quote the rental period in each car group:

   ```elixir
   for car_group <- [:economy, :compact, :full_size] do
     {:ok, rental} = EuRent.Rentals.book(car_group, pick_up_date, return_date)
     {car_group, EuRent.Pricing.quote_rental(rental).total}
   end
   ```

## Verification

The result holds one total for each car group, in euro cents:

```elixir
[economy: 24500, compact: 31500, full_size: 45500]
```

A `MatchError` in step 2 means that EuRent refused the booking. The error
shows the reason.

## Related

- [`EuRent.Rentals.book/3`](../api/EuRent.Rentals.html#book/3), for each
  reason a booking is refused
- [`EuRent.Pricing.quote_rental/1`](../api/EuRent.Pricing.html#quote_rental/1),
  for the fields of a quote
