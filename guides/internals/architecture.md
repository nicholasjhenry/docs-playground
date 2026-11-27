# Architecture

EuRent is one Mix application with two components, and each component has a
public part and an internal part. This page explains that structure, and why
the documentation is split along it.

## Components

A component is a namespace below `EuRent`, in its own directory below
`lib/eu_rent/`.

- **Rentals** books a rental. `EuRent.Rentals` is its public module, and
  `EuRent.Rentals.Rental` is its public struct. `EuRent.Rentals.CarGroup` and
  `EuRent.Rentals.RentalPeriod` are internal.
- **Pricing** quotes the price of a rental. `EuRent.Pricing` is its public
  module, and `EuRent.Pricing.Quote` is its public struct.
  `EuRent.Pricing.RateTable` is internal.

Pricing depends on Rentals, and only on its public part. `EuRent.Pricing`
reads a `EuRent.Rentals.Rental`, and it calls no internal module of Rentals.

## The public part and the internal part

A caller outside a component uses only its public modules. The internal
modules can then change with no change to a caller.

A public module declares itself in its module documentation:

```elixir
@moduledoc audience: :public
```

A module with no `audience` is internal. The default is the safe one. A new
module stays out of the published API until its author decides that it belongs
there.

## Why the documentation follows the boundary

One documentation set for every reader fails each of them. A developer who
calls EuRent sees `EuRent.Pricing.RateTable` beside `EuRent.Pricing`, and
cannot tell which one is safe to call. A maintainer needs both.

The usual way to hide a module from ExDoc is `@moduledoc false`. That hides
the module from every reader, the maintainer included, and it removes the text
that says what the module is for. The `audience` field keeps the text and
leaves the selection to each documentation set.

An umbrella project gives each application its own documentation, so it
separates components. It does not separate the public part of a component from
its internal part, and it adds a Mix project for each component. EuRent keeps
the standard layout of one Mix project, and selects modules by their metadata.

## The trade-off

The boundary is a convention. The compiler does not stop `EuRent.Pricing` from
calling `EuRent.Rentals.RentalPeriod`. The API set shows what is public, and a
review has to refuse a call that crosses the boundary.

## Related

- [README](README.md), for the documentation sets and how they are built
