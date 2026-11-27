# How to fix a module regex that matches nothing

This guide repairs a `:filter_modules` regex that leaves a documentation set
with no modules, and a `:groups_for_modules` regex that leaves a group empty.
ExDoc gives no warning in either case.

## Prerequisites

- ExDoc 0.40.
- A set in `docs_sets/0` of `mix.exs` that builds with no warning and shows no
  modules, or shows its modules outside their group.

## Steps

### 1. Find the option that holds the regex

Each option matches a different form of the module name:

| Option                | The regex matches       |
| --------------------- | ----------------------- |
| `:filter_modules`     | `Elixir.EuRent.Rentals` |
| `:groups_for_modules` | `EuRent.Rentals`        |

### 2. Add the prefix to a `:filter_modules` regex

Start the regex with `Elixir\.`:

```elixir
# No module matches
filter_modules: ~r/^EuRent\./

# Every module under EuRent matches
filter_modules: ~r/^Elixir\.EuRent\./
```

### 3. Remove the prefix from a `:groups_for_modules` regex

Start the regex with the name as the documentation shows it:

```elixir
# No module matches
groups_for_modules: [Rentals: ~r/^Elixir\.EuRent\.Rentals/]

# EuRent.Rentals and the modules under it match
groups_for_modules: [Rentals: ~r/^EuRent\.Rentals/]
```

### 4. Build the set

Use the name of your set in place of `<set>`:

```bash
mix docs.<set>
```

## Verify

Open `doc/<set>/index.html`. The Modules tab of the sidebar lists the modules
of the set, and each module is under its group.

## See Also

- [How to include only the first-level modules in a set](how-to-include-only-the-first-level-modules.md)
- [How to include a module and the modules under it](how-to-include-a-module-and-the-modules-under-it.md)
- [The form of a module name in each option](../showcase/configuration.md#the-form-of-a-module-name-in-each-option),
  for the reason the two forms differ and for the form `:nest_modules_by_prefix` takes
