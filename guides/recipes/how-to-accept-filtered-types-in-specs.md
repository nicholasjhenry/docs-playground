# How to accept filtered types in specs

This guide lets a documentation set build where a `@spec` or a `@type` names
a type from a module the set leaves out. ExDoc gives the warning
`reference to a filtered module` for each such spec, and no ExDoc option
stops it. The build captures the warnings of ExDoc and fails on the others
only.

## Prerequisites

- ExDoc 0.40.5.
- The `build_docs_set/1` function in `mix.exs`, which calls
  `ExDoc.generate/4` for one set and returns true where ExDoc gave a warning.
- A set that gives the warning at the line of a `@doc` or a `@typedoc` whose
  spec names the filtered type. The example is the `components` set from
  [How to include only the first-level modules in a set](how-to-include-only-the-first-level-modules.md).

## Steps

### 1. Mark the set

Add the key `:accept_filtered_references` to the entry of the set in
`docs_sets/0`, next to `:title`:

```elixir
components: [
  title: "EuRent Components",
  audience: "People who want one page for each component.",
  accept_filtered_references: true,
  docs: [
    filter_modules: ~r/^Elixir\.EuRent\.[^.]+$/
  ]
]
```

### 2. Add a function that runs ExDoc and captures its warnings

Add a private function to `mix.exs`:

```elixir
# Runs ExDoc and prints each warning, except "reference to a filtered module".
# Returns true where ExDoc gave a warning that was printed.
defp generate_and_accept_filtered_references(arguments) do
  {:ok, _} = Application.ensure_all_started(:ex_unit)

  stderr = ExUnit.CaptureIO.capture_io(:stderr, fn -> apply(ExDoc, :generate, arguments) end)

  refused =
    stderr
    |> String.split(~r/\n(?=\s*warning: )/)
    |> Enum.filter(&(&1 =~ "warning: "))
    |> Enum.reject(&(&1 =~ "warning: reference to a filtered module"))

  Enum.each(refused, &IO.puts(:stderr, &1))
  refused != []
end
```

### 3. Call the function from `build_docs_set/1`

In `build_docs_set/1`, replace the code from `generated =` to the end of the
function with:

```elixir
arguments = [set_config[:title], config[:version], [Mix.Project.compile_path()], options]

warned? =
  if set_config[:accept_filtered_references] do
    generate_and_accept_filtered_references(arguments)
  else
    # `apply/3` keeps mix.exs free of a compile-time reference to ExDoc, which
    # is a dependency of the dev environment only.
    ExDoc |> apply(:generate, arguments) |> Enum.any?(& &1.warned?)
  end

Mix.shell().info([:green, "Built the #{set} set at #{output}/index.html"])
warned?
```

### 4. Build the set

```bash
mix docs.components
```

## Verify

The command ends with this line and no warning:

```text
Built the components set at doc/components/index.html
```

On `doc/components/EuRent.Pricing.html`, the spec of `quote_rental/1` shows
the filtered types as text with no link.

A set that has the key still fails on every other warning. A link in a guide
to a file that does not exist gives:

```text
warning: documentation references file "README.md" but it does not exist
** (Mix) ExDoc gave warnings for: components
```

## Variations

### Keep the type in a module the set includes

Where you can change the code, define the type in a module that the set
includes, and name that type in the spec. The spec then has a link and ExDoc
gives no warning. `EuRent.Rentals.Rental.car_group/0` is an example. The
internal module `EuRent.Pricing.RateTable` names it in a spec, and the type
is in a public module.

### References in docs

The key also accepts a reference to a filtered module that a doc names in
backticks, because ExDoc gives the same message for it. To keep the build
strict for docs, leave the key out and use
[How to stop warnings for references to filtered modules](how-to-stop-warnings-for-references-to-filtered-modules.md).

## See Also

- [How to stop warnings for references to filtered modules](how-to-stop-warnings-for-references-to-filtered-modules.md)
- [How to build a set with module docs only](how-to-build-a-set-with-module-docs-only.md),
  which removes the specs from a set
