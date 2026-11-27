# How to build a set with module docs only

This guide builds a documentation set that shows the `@moduledoc` of each
module and none of its functions or types. It suits a reader, such as a
business analyst, who wants to know what each module is for. ExDoc has no
option for this, so the build gives ExDoc a copy of the compiled modules with
the function docs and the type docs removed.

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
# Copies each beam file with the function docs and the type docs removed
# from its Docs chunk, so that ExDoc finds the module docs only.
defp moduledocs_only_beams do
  dir = Path.join(Mix.Project.build_path(), "moduledocs_only")
  File.rm_rf!(dir)
  File.mkdir_p!(dir)

  for path <- Path.wildcard(Path.join(Mix.Project.compile_path(), "*.beam")) do
    {:ok, _module, chunks} = :beam_lib.all_chunks(String.to_charlist(path))

    chunks =
      for {name, data} <- chunks do
        if name == ~c"Docs" do
          {:docs_v1, anno, language, format, moduledoc, metadata, _docs} =
            :erlang.binary_to_term(data)

          docs_chunk = {:docs_v1, anno, language, format, moduledoc, metadata, []}
          {name, :erlang.term_to_binary(docs_chunk)}
        else
          {name, data}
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
  if set_config[:moduledocs_only] do
    moduledocs_only_beams()
  else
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

## See Also

- [How to stop warnings for references to filtered modules](how-to-stop-warnings-for-references-to-filtered-modules.md)
- [How to accept filtered types in specs](how-to-accept-filtered-types-in-specs.md)
- [The Docs chunk format, EEP 48](https://www.erlang.org/eeps/eep-0048)
