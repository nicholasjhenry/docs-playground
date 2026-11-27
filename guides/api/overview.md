# Overview

The public API of EuRent has two components. Each component has one module of
functions and one struct.

| Component | Functions        | Struct                  |
| --------- | ---------------- | ----------------------- |
| Rentals   | `EuRent.Rentals` | `EuRent.Rentals.Rental` |
| Pricing   | `EuRent.Pricing` | `EuRent.Pricing.Quote`  |

## Car groups

`EuRent.Rentals.book/3` accepts these car groups, as the type
`t:EuRent.Rentals.Rental.car_group/0` gives them.

| Car group    | Daily rate, in euro cents |
| ------------ | ------------------------- |
| `:economy`   | 3500                      |
| `:compact`   | 4500                      |
| `:full_size` | 6500                      |

## Amounts

Every amount is an integer number of euro cents. `4500` is 45.00 EUR.

## Rental period

A rental period runs from the pick-up date to the return date. It lasts 1 to
90 days.

## Booking errors

`EuRent.Rentals.book/3` returns `{:error, reason}` with one of these reasons,
as the type `t:EuRent.Rentals.booking_error/0` gives them.

| Reason                      | Condition                                         |
| --------------------------- | ------------------------------------------------- |
| `:unknown_car_group`        | The car group is not an EuRent car group.         |
| `:return_not_after_pick_up` | The return date is on or before the pick-up date. |
| `:rental_too_long`          | The rental period is longer than 90 days.         |
