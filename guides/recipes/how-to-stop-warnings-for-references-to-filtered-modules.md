# How to stop warnings for references to filtered modules

This guide clears the warning `reference to a filtered module` for a module
that a doc names in backticks. The warning comes where one documentation set
leaves out a module and another set includes it.

## Prerequisites

- ExDoc 0.40.
- A set in `docs_sets/0` of `mix.exs` that gives the warning for a reference
  in a `@moduledoc`, a `@doc`, or a guide. The example is the `rentals` set
  from
  [How to include a module and the modules under it](how-to-include-a-module-and-the-modules-under-it.md).
- The warning does not point at a `@spec` or a `@type`. For those, see
  [How to accept filtered types in specs](how-to-accept-filtered-types-in-specs.md).

## Steps

### 1. Find the reference

Build the set:

```bash
mix docs.rentals
```

The warning names the file and the line of the doc:

```text
warning: reference to a filtered module
└─ lib/eu_rent/rentals.ex:20: EuRent.Rentals (module)
```

Line 20 of that file holds the reference `EuRent.Pricing`.

### 2. Turn off the link for the reference

Add `:skip_code_autolink_to` to the options of the set, with the reference
from Step 1 as it is written in the doc:

```elixir
rentals: [
  title: "EuRent Rentals",
  audience: "People who work on the rentals component.",
  docs: [
    filter_modules: ~r/^Elixir\.EuRent\.Rentals(\.|$)/,
    skip_code_autolink_to: ["EuRent.Pricing"]
  ]
]
```

### 3. Build the set again

```bash
mix docs.rentals
```

## Verify

The command ends with this line and no warning:

```text
Built the rentals set at doc/rentals/index.html
```

On `doc/rentals/EuRent.Rentals.html`, `EuRent.Pricing` shows as code with no
link.

## Variations

### Every reference to a module and its functions

Give a function in place of the list. The function receives the text of each
reference:

```elixir
skip_code_autolink_to: fn reference ->
  String.contains?(reference, [
    "EuRent.Rentals.CarGroup",
    "EuRent.Rentals.RentalPeriod",
    "EuRent.Pricing.RateTable"
  ])
end
```

### A reference in a guide

A guide belongs to one set, so it can link to the page in the other set by
hand. ExDoc gives no warning for the link, and the reader can follow it:

```markdown
[`EuRent.Rentals.CarGroup`](../internals/EuRent.Rentals.CarGroup.html)
```

## See Also

- [How to accept filtered types in specs](how-to-accept-filtered-types-in-specs.md)
- [The link options of ExDoc](../showcase/configuration.md)
