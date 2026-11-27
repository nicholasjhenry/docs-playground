# How to group modules as public and internal by their depth

This guide builds a documentation set whose sidebar has two groups. The
Public group holds the modules directly under `EuRent`. The Internal group
holds the modules under those.

## Prerequisites

- ExDoc 0.40.
- The `docs_sets/0` function in `mix.exs`, which holds one entry for each
  documentation set.

## Steps

### 1. Add the set

Add an entry to `docs_sets/0`:

```elixir
layers: [
  title: "EuRent Layers",
  audience: "People who want the public modules apart from the internal ones.",
  docs: [
    filter_modules: ~r/^Elixir\.EuRent\./,
    groups_for_modules: [
      Public: ~r/^EuRent\.[^.]+$/,
      Internal: ~r/^EuRent\./
    ],
    nest_modules_by_prefix: [EuRent.Rentals, EuRent.Pricing]
  ]
]
```

Keep the Public group first. A module goes to the first group it matches, and
the Internal regex also matches the public modules.

### 2. Build the set

```bash
mix docs.layers
```

## Verify

Open `doc/layers/index.html`. The sidebar shows the two groups:

```text
Public
  EuRent.Pricing
  EuRent.Rentals
Internal
  EuRent.Pricing
    .Quote
    .RateTable
  EuRent.Rentals
    .CarGroup
    .Rental
    .RentalPeriod
```

## Variations

### The layers of one component

Start each regex at the component. The Public group then holds the modules
directly under `EuRent.Rentals`:

```elixir
filter_modules: ~r/^Elixir\.EuRent\.Rentals\./,
groups_for_modules: [
  Public: ~r/^EuRent\.Rentals\.[^.]+$/,
  Internal: ~r/^EuRent\.Rentals\./
],
nest_modules_by_prefix: [EuRent.Rentals]
```

In this project every module under `EuRent.Rentals` is at one depth, so the
Internal group of this variation is empty.

### Public and internal by metadata

The `api` set in `mix.exs` selects modules by `@moduledoc audience: :public`
in place of depth.

## See Also

- [How to group internal modules by their parent module](how-to-group-internal-modules-by-parent-module.md)
- [How to give nested modules a titled heading](how-to-give-nested-modules-a-titled-heading.md)
- [The form of a module name in each option](../showcase/configuration.md#the-form-of-a-module-name-in-each-option)
