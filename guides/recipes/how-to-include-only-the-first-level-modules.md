# How to include only the first-level modules in a set

This guide builds a documentation set that holds the modules directly under
`EuRent`, and none of the modules under those.

## Prerequisites

- ExDoc 0.40.
- The `docs_sets/0` function in `mix.exs`, which holds one entry for each
  documentation set.

## Steps

### 1. Add the set

Add an entry to `docs_sets/0`:

```elixir
components: [
  title: "EuRent Components",
  audience: "People who want one page for each component.",
  docs: [
    filter_modules: ~r/^Elixir\.EuRent\.[^.]+$/
  ]
]
```

### 2. Build the set

```bash
mix docs.components
```

## Verify

Open `doc/components/index.html`. The sidebar lists two modules:

```text
EuRent.Pricing
EuRent.Rentals
```

In this project the command then stops with this message, after it has
written the pages:

```text
** (Mix) ExDoc gave warnings for: components
```

The docs and the specs of the two modules name modules that the set leaves
out. The two guides on warnings under See Also clear the message.

## Variations

### The first level under another module

Put the parent module in the regex. This regex keeps the modules directly
under `EuRent.Rentals`:

```elixir
filter_modules: ~r/^Elixir\.EuRent\.Rentals\.[^.]+$/
```

## See Also

- [How to include a module and the modules under it](how-to-include-a-module-and-the-modules-under-it.md)
- [How to fix a module regex that matches nothing](how-to-fix-a-module-regex-that-matches-nothing.md)
- [How to stop warnings for references to filtered modules](how-to-stop-warnings-for-references-to-filtered-modules.md)
- [How to accept filtered types in specs](how-to-accept-filtered-types-in-specs.md)
- [The form of a module name in each option](../showcase/configuration.md#the-form-of-a-module-name-in-each-option)
