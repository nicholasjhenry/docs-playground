# How to group internal modules by their parent module

This guide builds a documentation set whose sidebar has a Public group for
the modules directly under `EuRent`, and one group for each parent module
that holds the modules under it. The build makes the groups from the compiled
modules, so a new module gets its group with no change to `mix.exs`.

## Prerequisites

- ExDoc 0.40.
- The `build_docs_set/1` function in `mix.exs`, which calls the `:docs` value
  of a set where that value is a function. See
  [How to compute the options of a set from the compiled modules](how-to-compute-options-from-the-compiled-modules.md).

## Steps

### 1. Write a function that returns the options

Add a private function to `mix.exs`:

```elixir
defp by_parent_docs do
  {:ok, modules} = :application.get_key(:eu_rent, :modules)

  internal_groups =
    modules
    |> Enum.filter(&(length(Module.split(&1)) > 2))
    |> Enum.group_by(&(&1 |> Module.split() |> Enum.drop(-1) |> Enum.join(".")))
    |> Enum.sort()

  [
    filter_modules: ~r/^Elixir\.EuRent\./,
    groups_for_modules: [{"Public", ~r/^EuRent\.[^.]+$/} | internal_groups]
  ]
end
```

### 2. Add the set

Add an entry to `docs_sets/0`, and give the function from Step 1 as its
`:docs` value:

```elixir
by_parent: [
  title: "EuRent by Parent",
  audience: "People who want the internal modules under their parent.",
  docs: &by_parent_docs/0
]
```

### 3. Build the set

```bash
mix docs.by_parent
```

## Verify

Open `doc/by_parent/index.html`. The sidebar shows three groups:

```text
Public
  EuRent.Pricing
  EuRent.Rentals
EuRent.Pricing
  EuRent.Pricing.Quote
  EuRent.Pricing.RateTable
EuRent.Rentals
  EuRent.Rentals.CarGroup
  EuRent.Rentals.Rental
  EuRent.Rentals.RentalPeriod
```

## Variations

### Groups written by hand

Where the parents are few and fixed, write one regex for each parent in place
of the function:

```elixir
groups_for_modules: [
  Public: ~r/^EuRent\.[^.]+$/,
  "EuRent.Pricing": ~r/^EuRent\.Pricing\./,
  "EuRent.Rentals": ~r/^EuRent\.Rentals\./
]
```

## See Also

- [How to group modules as public and internal by their depth](how-to-group-modules-as-public-and-internal.md)
- [How to give nested modules a titled heading](how-to-give-nested-modules-a-titled-heading.md)
