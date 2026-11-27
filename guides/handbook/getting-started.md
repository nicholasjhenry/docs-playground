# Getting started

In this tutorial, we book a rental of a compact car for one week, and we quote
its price. At the end, we will have a rental and a quote of 315.00 EUR for it.

## What we need

- Elixir 1.20 or later.
- A copy of this project, with its dependencies fetched by `mix deps.get`.

## Step 1: Start a session

We start an interactive Elixir session with EuRent loaded. We run this command
in the directory of the project:

```bash
iex -S mix
```

We should see a prompt that waits for our input:

```text
iex(1)>
```

## Step 2: Book a rental

We book a compact car from 1 March 2027 to 8 March 2027:

```elixir
{:ok, rental} = EuRent.Rentals.book(:compact, ~D[2027-03-01], ~D[2027-03-08])
```

We should see the rental:

```elixir
{:ok,
 %EuRent.Rentals.Rental{
   car_group: :compact,
   pick_up_date: ~D[2027-03-01],
   return_date: ~D[2027-03-08]
 }}
```

## Step 3: Count the rental days

EuRent prices a rental by its rental days, so we count them:

```elixir
EuRent.Rentals.Rental.rental_days(rental)
```

We should see `7`.

## Step 4: Quote the price

We ask for the price of our rental:

```elixir
EuRent.Pricing.quote_rental(rental)
```

We should see a quote. Its amounts are in euro cents, so `31500` is 315.00 EUR:

```elixir
%EuRent.Pricing.Quote{rental_days: 7, daily_rate: 4500, total: 31500}
```

## Step 5: Try a booking that EuRent refuses

We book a rental with a return date before its pick-up date:

```elixir
EuRent.Rentals.book(:compact, ~D[2027-03-08], ~D[2027-03-01])
```

We should see that EuRent refuses the booking, and gives the reason:

```elixir
{:error, :return_not_after_pick_up}
```

## What we built

We booked a rental, counted its rental days, quoted its price, and saw EuRent
refuse a booking.

## Where to go next

- [How to compare the price of a rental across car groups](how-to-compare-car-group-prices.md)
- [EuRent API](../api/index.html), for every function and every reason a
  booking is refused
