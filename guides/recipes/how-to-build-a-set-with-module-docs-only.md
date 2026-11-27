# How to build a set with module docs only

This guide builds a documentation set that shows the `@moduledoc` of each
module and none of its functions or types. It suits a reader, such as a
business analyst, who wants to know what each module is for. ExDoc has no
option for this, so the build gives ExDoc a copy of the compiled modules with
the function docs and the type docs removed. A set asks for this with the key
`:moduledocs_only`.

## Prerequisites

- ExDoc 0.40.5.
- The `build_docs_set/1` function in `mix.exs`, which calls
  `ExDoc.generate/4` for one set.

## Steps

### 1. Add the set

Add an entry to `docs_sets/0`, with the key `:moduledocs_only` next to
`:title`:

```elixir
business: [
  title: "EuRent Business",
  audience: "Business analysts who read what each module is for.",
  moduledocs_only: true,
  docs: [
    filter_modules: fn _module, metadata -> metadata[:audience] == :public end,
    skip_code_autolink_to: &(&1 =~ ~r{/\d+$}),
    groups_for_modules: component_groups()
  ]
]
```

The `:skip_code_autolink_to` function turns off the link of each reference to
a function, such as `EuRent.Rentals.book/3`. The set has no functions to link
to.

### 2. Add a function that copies the compiled modules

Add a private function to `mix.exs`:

```elixir
# Copies each beam file to `_build/<env>/<name>/`. A copy keeps the function
# docs and the type docs for which `keep?` returns true, so that ExDoc finds
# those docs and the module docs only.
defp beams_with_docs(name, keep?) do
  dir = Path.join(Mix.Project.build_path(), name)
  File.rm_rf!(dir)
  File.mkdir_p!(dir)

  for path <- Path.wildcard(Path.join(Mix.Project.compile_path(), "*.beam")) do
    {:ok, _module, chunks} = :beam_lib.all_chunks(String.to_charlist(path))

    chunks =
      for {chunk, data} <- chunks do
        if chunk == ~c"Docs" do
          {:docs_v1, anno, language, format, moduledoc, metadata, docs} =
            :erlang.binary_to_term(data)

          docs_chunk =
            {:docs_v1, anno, language, format, moduledoc, metadata, Enum.filter(docs, keep?)}

          {chunk, :erlang.term_to_binary(docs_chunk)}
        else
          {chunk, data}
        end
      end

    {:ok, binary} = :beam_lib.build_module(chunks)
    File.write!(Path.join(dir, Path.basename(path)), binary)
  end

  dir
end
```

### 3. Choose the directory in `build_docs_set/1`

In `build_docs_set/1`, add this before the call to `ExDoc.generate/4`:

```elixir
source_beams =
  cond do
    set_config[:moduledocs_only] ->
      beams_with_docs("moduledocs_only", fn _entry -> false end)

    true ->
      Mix.Project.compile_path()
  end
```

### 4. Pass the directory to ExDoc

In the same call, replace `[Mix.Project.compile_path()]` with the value from
Step 3:

```elixir
generated =
  apply(ExDoc, :generate, [
    set_config[:title],
    config[:version],
    [source_beams],
    options
  ])
```

### 5. Build the set

```bash
mix docs.business
```

## Verify

The command ends with this line and no warning:

```text
Built the business set at doc/business/index.html
```

Open `doc/business/EuRent.Rentals.html`. The page shows the module doc, and
has no Summary, Types, or Functions section. The sidebar entry of the module
lists no functions.

Build the `api` set and open `doc/api/EuRent.Rentals.html`. That page still
shows its functions.

## Variations

### Every module, not the public ones only

Remove `:filter_modules` from the options of the set.

### Remove the functions and keep the types: `:exclude_functions`

A second key, `:exclude_functions`, removes the functions and the macros of
each module and keeps the types that the module defines.

Add the key to a set in place of `:moduledocs_only`, and let the references
to types keep their links:

```elixir
data: [
  title: "EuRent Data",
  audience: "People who read what each module is for and the data it defines.",
  exclude_functions: true,
  docs: [
    filter_modules: fn _module, metadata -> metadata[:audience] == :public end,
    skip_code_autolink_to: &(&1 =~ ~r{/\d+$} and not String.starts_with?(&1, "t:")),
    groups_for_modules: component_groups()
  ]
]
```

Add a branch for the key to the `cond` from Step 3, above `true ->`:

```elixir
set_config[:exclude_functions] ->
  beams_with_docs("exclude_functions", fn {{kind, _name, _arity}, _, _, _, _} ->
    kind not in [:function, :macro]
  end)
```

After `mix docs.data`, `doc/data/EuRent.Rentals.html` shows the module doc, a
Summary that lists the types, and a Types section with `booking_error/0`. It
has no Functions section. A reference such as `t:EuRent.Rentals.Rental.t/0`
is a link, and a reference such as `EuRent.Rentals.book/3` is code with no
link.

A type that names a type from a module the set leaves out gives the warning
`reference to a filtered module`. See
[How to accept filtered types in specs](how-to-accept-filtered-types-in-specs.md).

The branch also keeps the callbacks of a behaviour, which have the kinds
`:callback` and `:macrocallback`. [VERIFY]

## See Also

- [How to stop warnings for references to filtered modules](how-to-stop-warnings-for-references-to-filtered-modules.md)
- [How to accept filtered types in specs](how-to-accept-filtered-types-in-specs.md)
- [The Docs chunk format, EEP 48](https://www.erlang.org/eeps/eep-0048)
