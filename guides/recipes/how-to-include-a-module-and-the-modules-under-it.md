# How to include a module and the modules under it

This guide builds a documentation set that holds `EuRent.Rentals` and every
module under it, and no other module.

## Prerequisites

- ExDoc 0.40.
- The `docs_sets/0` function in `mix.exs`, which holds one entry for each
  documentation set.

## Steps

### 1. Add the set

Add an entry to `docs_sets/0`:

```elixir
rentals: [
  title: "EuRent Rentals",
  audience: "People who work on the rentals component.",
  docs: [
    filter_modules: ~r/^Elixir\.EuRent\.Rentals(\.|$)/
  ]
]
```

### 2. Build the set

```bash
mix docs.rentals
```

## Verify

Open `doc/rentals/index.html`. The sidebar lists four modules:

```text
EuRent.Rentals
EuRent.Rentals.CarGroup
EuRent.Rentals.Rental
EuRent.Rentals.RentalPeriod
```

In this project the command then stops with this message, after it has
written the pages:

```text
** (Mix) ExDoc gave warnings for: rentals
```

The module doc of `EuRent.Rentals` names `EuRent.Pricing`, which the set
leaves out.
[How to stop warnings for references to filtered modules](how-to-stop-warnings-for-references-to-filtered-modules.md)
clears the message for this set.

## Variations

### The modules under it, without the module itself

End the regex at the dot:

```elixir
filter_modules: ~r/^Elixir\.EuRent\.Rentals\./
```

## See Also

- [How to include only the first-level modules in a set](how-to-include-only-the-first-level-modules.md)
- [How to fix a module regex that matches nothing](how-to-fix-a-module-regex-that-matches-nothing.md)
- [The form of a module name in each option](../showcase/configuration.md#the-form-of-a-module-name-in-each-option)
