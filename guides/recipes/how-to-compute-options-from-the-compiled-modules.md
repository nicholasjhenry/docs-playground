# How to compute the options of a set from the compiled modules

This guide builds a documentation set whose ExDoc options come from the list
of modules in the application. The example nests every module that has
modules under it, with no list of prefixes to keep up to date.

## Prerequisites

- ExDoc 0.40.
- The `build_docs_set/1` function in `mix.exs`, which calls the `:docs` value
  of a set where that value is a function.

## Steps

### 1. Write a function that returns the options

Add a private function to `mix.exs`:

```elixir
defp nested_docs do
  {:ok, modules} = :application.get_key(:eu_rent, :modules)
  names = Enum.map(modules, &inspect/1)

  parents =
    Enum.filter(names, fn name ->
      Enum.any?(names, &String.starts_with?(&1, name <> "."))
    end)

  [nest_modules_by_prefix: parents]
end
```

### 2. Add the set

Add an entry to `docs_sets/0`, and give the function from Step 1 as its
`:docs` value:

```elixir
nested: [
  title: "EuRent Nested",
  audience: "People who want each module under its parent.",
  docs: &nested_docs/0
]
```

### 3. Build the set

```bash
mix docs.nested
```

## Verify

Open `doc/nested/index.html`. The sidebar shows each child module under the
name of its parent:

```text
EuRent.Pricing
EuRent.Rentals
EuRent.Pricing
  .Quote
  .RateTable
EuRent.Rentals
  .CarGroup
  .Rental
  .RentalPeriod
```

A `MatchError` with `:undefined` in Step 3 means that the function ran before
the compile. Call `:application.get_key/2` only inside the function that the
`:docs` value names. `docs_sets/0` itself runs when Mix loads the project,
before the modules exist.

## See Also

- [How to group internal modules by their parent module](how-to-group-internal-modules-by-parent-module.md)
- [The `showcase` set in `mix.exs`](../../mix.exs), which also gives its
  options as a function
