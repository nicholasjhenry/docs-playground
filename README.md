# EuRent

A proof of concept: one Mix application, in the standard file layout, that
builds four documentation sets with [ExDoc](https://hexdocs.pm/ex_doc). It is
not an umbrella project.

EuRent itself is a small example application that books car rentals and quotes
their prices.

## Quick Start

```bash
mix deps.get
mix docs
open doc/index.html
```

`mix docs` builds every set. `mix docs.handbook`, `mix docs.api`,
`mix docs.internals`, and `mix docs.showcase` each build one.

## Documentation Sets

| Set         | Reader                                       | Modules            | Pages                                                    | Output           |
| ----------- | -------------------------------------------- | ------------------ | -------------------------------------------------------- | ---------------- |
| `handbook`  | A person who learns EuRent                   | None               | A tutorial and a how-to guide                            | `doc/handbook/`  |
| `api`       | A developer who calls EuRent                 | The public modules | A reference overview                                     | `doc/api/`       |
| `internals` | A maintainer who changes EuRent              | Every module       | An explanation, and this README                          | `doc/internals/` |
| `showcase`  | A person who wants to see every ExDoc option | Every module       | A reference of every option, and one page of each format | `doc/showcase/`  |

`doc/index.html` links to the four sets.

## How It Works

**The sets are data in `mix.exs`.** `docs_sets/0` returns one entry for each
set. An entry holds a title, a reader, and the ExDoc options of the set, in
the form that the `:docs` key of a project takes.

**An alias builds each set.** The `docs` alias replaces the `mix docs` task of
ExDoc. It compiles the project, then calls `ExDoc.generate/4` one time for
each set, with the options of the set and the output directory `doc/<set>/`.
`ExDoc.generate/4` is the function that the `mix docs` task of ExDoc calls.

**A set selects its modules with `:filter_modules`.** A public module declares
`@moduledoc audience: :public`. The `api` set keeps the modules with that
metadata, the `handbook` set keeps none, and the `internals` set keeps all.

**A set selects its pages with `:extras`.** The pages of each set are in
`guides/<set>/`.

**A link from one set to another is a relative link.** A page of the handbook
links to the `api` set as `../api/EuRent.Rentals.html#book/3`. ExDoc links a
name in backticks only to a module of the same set, and warns about a name
that refers to a module the set filters out.

**The `showcase` set sets every option of ExDoc.** `showcase_docs/0` in
`mix.exs` holds the options, and `guides/showcase/configuration.md` gives the
value and the effect of each one.

**A warning fails the build.** `mix docs` exits with an error where ExDoc
warns. A page of the `api` set that names an internal module in backticks
therefore stops the build.

## File Layout

```text
mix.exs                 the sets, and the aliases that build them
lib/eu_rent/            the application, one directory for each component
guides/handbook/        the pages of the handbook set
guides/api/             the pages of the api set
guides/internals/       the pages of the internals set
guides/showcase/        the pages, the images, and the assets of the showcase set
doc/                    the output, one directory for each set
```

## Adding a Set

1. Add an entry to `docs_sets/0` in `mix.exs`, with `:title`, `:audience`, and
   `:docs`.
2. Put the pages of the set in `guides/<set>/`, and list them in `:extras`.
3. Run `mix docs.<set>`.

## Limits

- The `docs` alias takes no command line options, so `mix docs --open` does
  not open a browser.
- Each set builds the HTML format only, apart from the `showcase` set, which
  also builds Markdown and EPUB.
- The pages of the `showcase` set load the Mermaid script from
  `cdn.jsdelivr.net`, so its diagram needs a network connection.
- The search of a set finds only the pages of that set.

## Agent Skills

The [agents-playbook](https://github.com/nicholasjhenry/agents-playbook) is a
git submodule at `.vendor/agents-playbook`. `.claude/skills/` links to the
skills this project uses. After a fresh clone, run
`git submodule update --init` so that the links resolve.
