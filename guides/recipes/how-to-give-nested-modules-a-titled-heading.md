# How to give nested modules a titled heading

This guide builds a documentation set in which each parent module and the
modules nested under it sit under a heading with a title of your own. The
heading that `:nest_modules_by_prefix` prints is always the prefix, so the
title comes from a group.

## Prerequisites

- ExDoc 0.40.
- The `docs_sets/0` function in `mix.exs`, which holds one entry for each
  documentation set.

## Steps

### 1. Add the set

Add an entry to `docs_sets/0`, with one group for each parent module:

```elixir
titled: [
  title: "EuRent Titled",
  audience: "People who want a title on each component.",
  docs: [
    groups_for_modules: [
      "Rentals: booking and validation": ~r/^EuRent\.Rentals(\.|$)/,
      "Pricing: rates and quotes": ~r/^EuRent\.Pricing(\.|$)/
    ],
    nest_modules_by_prefix: [EuRent.Rentals, EuRent.Pricing]
  ]
]
```

Each regex ends with `(\.|$)`, so that the group holds the parent module
together with the modules under it.

### 2. Build the set

```bash
mix docs.titled
```

## Verify

Open `doc/titled/index.html`. The sidebar shows each title, then the parent
module, then the nested modules:

```text
Rentals: booking and validation
  EuRent.Rentals
  .CarGroup
  .Rental
  .RentalPeriod
Pricing: rates and quotes
  EuRent.Pricing
  .Quote
  .RateTable
```

The sidebar prints no `EuRent.Rentals` prefix heading above `.CarGroup`. ExDoc
leaves that heading out where the entry before the nested modules is the
parent module itself.

## See Also

- [How to group modules as public and internal by their depth](how-to-group-modules-as-public-and-internal.md)
- [How to group internal modules by their parent module](how-to-group-internal-modules-by-parent-module.md)
- [The module options of ExDoc](../showcase/configuration.md)
