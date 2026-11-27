# Rendering

This page holds content that only the configuration of the showcase set
renders. Each section names the option that renders it.

## A Mermaid diagram

The `:before_closing_body_tag` option adds the script that draws this diagram.

```mermaid
flowchart LR
  Caller --> Rentals[EuRent.Rentals]
  Caller --> Pricing[EuRent.Pricing]
  Pricing --> Rental[EuRent.Rentals.Rental]
  Rentals --> Rental
```

## An image from the assets

The `:assets` option copies `guides/showcase/assets/` to `assets/` in the
output, where this image is read.

![Daily rate of each car group](assets/daily-rates.svg)

## A footnote

The `:markdown_processor` option sets `footnotes: true`, so this sentence has
a footnote.[^1]

[^1]: The text of the footnote is at the end of the page.

## A name that is not linked

The `:skip_code_autolink_to` option names `EuRent.Pricing.quote_rental/1`, so
ExDoc does not link it. ExDoc links `EuRent.Rentals.book/3`, which the option
does not name.

## A reference to a function that does not exist

`EuRent.Pricing.RateTable.weekend_rate/1` is not a function of EuRent. The
`:skip_undefined_reference_warnings_on` option names it, so ExDoc gives no
warning for this page.
