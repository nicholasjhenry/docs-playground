# Configuration

The showcase set sets every option of ExDoc 0.40.5. Each table gives the
value of an option in this set, and the effect of that value in the built
set. The values are in `showcase_docs/0` in `mix.exs`.

## The project

| Option          | Value in this set                             | Effect in this set                                                     |
| --------------- | --------------------------------------------- | ---------------------------------------------------------------------- |
| `:description`  | `"Every configuration option of ExDoc, …"`    | The first line of `llms.txt` after its title.                          |
| `:authors`      | `["The EuRent maintainers"]`                  | The `author` meta tag of each page, and the creator of the EPUB file.  |
| `:language`     | `"en-GB"`                                     | The `lang` attribute of each page, and the language of the EPUB file.  |
| `:proglang`     | `:elixir`                                     | Names and signatures are written as Elixir writes them.                |
| `:homepage_url` | `"https://example.com/eu_rent"`               | The logo and the project name in the sidebar link to this URL.         |
| `:canonical`    | `"https://example.com/eu_rent/docs/showcase"` | Each page has a `rel="canonical"` link to its own file below this URL. |

## The source links

| Option                | Value in this set                                            | Effect in this set                                                                                 |
| --------------------- | ------------------------------------------------------------ | -------------------------------------------------------------------------------------------------- |
| `:source_url`         | `"https://example.com/eu_rent"`                              | The View Source link of the API Reference page opens this URL.                                     |
| `:source_url_pattern` | `"https://example.com/eu_rent/blob/v0.1.0/%{path}#L%{line}"` | The View Source link of each module, function, type, and page opens its file and line at this URL. |
| `:source_ref`         | `"v0.1.0"`                                                   | None. ExDoc reads it only where `:source_url_pattern` is not set.                                  |

## The formats

| Option                | Value in this set                             | Effect in this set                                                                                       |
| --------------------- | --------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| `:formatters`         | `["html", "markdown", "epub"]`                | The output holds the HTML pages, a `.md` file for each page with `llms.txt`, and `EuRent Showcase.epub`. |
| `:markdown_processor` | `{ExDoc.Markdown.Earmark, [footnotes: true]}` | The [Rendering](rendering.md) page has a footnote.                                                       |

## The pages

| Option                   | Value in this set                        | Effect in this set                                                                          |
| ------------------------ | ---------------------------------------- | ------------------------------------------------------------------------------------------- |
| `:main`                  | `"configuration"`                        | `index.html` opens this page.                                                               |
| `:api_reference`         | `true`                                   | The set has an API Reference page.                                                          |
| `:api_reference_noindex` | `true`                                   | The API Reference page has a `robots` meta tag with the content `noindex`.                  |
| `:extra_section`         | `"Showcase"`                             | The sidebar tab of the pages has the name Showcase.                                         |
| `:extras`                | Five files and two URLs                  | The sidebar lists the five pages and the two links.                                         |
| `:groups_for_extras`     | `Reference`, `Page formats`, and `ExDoc` | The sidebar lists the pages and the links below these three headings.                       |
| `:redirects`             | `"options"` and `"mermaid"`              | `options.html` opens this page, and `mermaid.html` opens the diagram of the Rendering page. |

## The options of a page

An entry of `:extras` takes these options.

| Option         | Value in this set                            | Effect in this set                                                                         |
| -------------- | -------------------------------------------- | ------------------------------------------------------------------------------------------ |
| `:title`       | `"Cheatsheet"`, `"Notebook"`, and `"Notice"` | The sidebar shows these titles in place of the titles of the files.                        |
| `:filename`    | `"eu-rent-cheatsheet"`                       | The cheatsheet is built as `eu-rent-cheatsheet.html`.                                      |
| `:source`      | `"guides/showcase/cheatsheet.cheatmd"`       | The View Source link of the cheatsheet opens this path. It is the path of the file itself. |
| `:search_data` | Two entries, with the type `cheatsheet`      | A search finds the cheatsheet by these two entries, and not by its text.                   |
| `:url`         | Two pages of the ExDoc documentation         | The sidebar holds a link to each URL, and the set holds no page for it.                    |

Each entry of `:search_data` is a map with these keys.

| Key       | Value in this set                        | Effect in this set                                    |
| --------- | ---------------------------------------- | ----------------------------------------------------- |
| `:anchor` | `"booking"` and `"pricing"`              | A search result opens the cheatsheet at this heading. |
| `:title`  | `"Book a rental"` and `"Quote a rental"` | The search result shows this title.                   |
| `:type`   | `"cheatsheet"`                           | The search result shows this type.                    |
| `:body`   | `"book/3"` and `"quote_rental/1"`        | A search for this text finds the entry.               |

The extension of a file decides how ExDoc renders it.

| Extension  | Page of this set                 | Rendering                                 |
| ---------- | -------------------------------- | ----------------------------------------- |
| `.md`      | This page, and Rendering         | Markdown.                                 |
| `.cheatmd` | [Cheatsheet](cheatsheet.cheatmd) | Markdown, in the columns of a cheatsheet. |
| `.livemd`  | [Notebook](notebook.livemd)      | Markdown, with a Run in Livebook badge.   |
| `.txt`     | [Notice](notice.txt)             | The text as it is, with no formatting.    |

## The modules

| Option                    | Value in this set                       | Effect in this set                                                                          |
| ------------------------- | --------------------------------------- | ------------------------------------------------------------------------------------------- |
| `:filter_modules`         | `~r/^Elixir\.EuRent\./`                 | The set holds every module of EuRent.                                                       |
| `:groups_for_modules`     | `Public modules` and `Internal modules` | The sidebar lists the modules below these two headings.                                     |
| `:nest_modules_by_prefix` | `[EuRent.Rentals, EuRent.Pricing]`      | The sidebar shows `EuRent.Rentals.Rental` as `.Rental`, below the heading `EuRent.Rentals`. |

### The form of a module name in each option

The options that select modules do not match the same form of a module name.
A regex written for one option does not match in another.

| Option                    | Pattern                                   | The pattern is matched against                                                                                                   | `EuRent.Rentals` is matched as |
| ------------------------- | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | ------------------------------ |
| `:filter_modules`         | A regex, or a string that holds a regex   | The module atom as a string, from `Atom.to_string/1`. An Elixir module has the `Elixir.` prefix. An Erlang module has no prefix. | `"Elixir.EuRent.Rentals"`      |
| `:filter_modules`         | A function of the module and its metadata | The module atom.                                                                                                                 | `EuRent.Rentals`               |
| `:groups_for_modules`     | A regex                                   | The name as the documentation shows it, with no prefix.                                                                          | `"EuRent.Rentals"`             |
| `:groups_for_modules`     | A string                                  | The name as the documentation shows it. The whole name must be equal to the string.                                              | `"EuRent.Rentals"`             |
| `:groups_for_modules`     | A module                                  | The module atom.                                                                                                                 | `EuRent.Rentals`               |
| `:nest_modules_by_prefix` | A module                                  | The start of the name as the documentation shows it. This option takes no regex.                                                 | `EuRent.Rentals`               |

These two regexes select the same modules, each in the form of its option:

```elixir
filter_modules: ~r/^Elixir\.EuRent\.Rentals(\.|$)/,
groups_for_modules: [Rentals: ~r/^EuRent\.Rentals(\.|$)/]
```

A regex of `:filter_modules` with no `Elixir.` prefix after its `^` matches no
Elixir module, so the set holds no module. ExDoc gives no warning about the
regex. It warns only where a page names a module that is then not in the set.

A module goes to the first group of `:groups_for_modules` that matches it.

## The functions and the types of a module

| Option                   | Value in this set                                   | Effect in this set                                                                                  |
| ------------------------ | --------------------------------------------------- | --------------------------------------------------------------------------------------------------- |
| `:groups_for_docs`       | `Booking` and `Quoting`, by the `:section` metadata | `EuRent.Rentals.book/3` is below the heading Booking, and `EuRent.Pricing` has the heading Quoting. |
| `:default_group_for_doc` | `Lookups`, for the `:section` metadata `:lookup`    | `EuRent.Pricing.RateTable.daily_rate/1` is below the heading Lookups, which has a description.      |
| `:annotations_for_docs`  | The `:unit` metadata, as `unit: <unit>`             | `EuRent.Rentals.Rental.rental_days/1` has the annotation `unit: days` beside its signature.         |

## The links

| Option                                  | Value in this set                               | Effect in this set                                                                             |
| --------------------------------------- | ----------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| `:deps`                                 | `[elixir: "https://hexdocs.pm/elixir/1.20.5/"]` | A link to a module of Elixir, such as `Date`, opens the documentation of Elixir 1.20.5.        |
| `:skip_code_autolink_to`                | `["EuRent.Pricing.quote_rental/1"]`             | ExDoc links this name on no page. The Rendering page shows it.                                 |
| `:skip_undefined_reference_warnings_on` | `["guides/showcase/rendering.md"]`              | ExDoc gives no warning for the function that the Rendering page names and that does not exist. |

## The appearance

| Option                       | Value in this set                                                       | Effect in this set                                                                               |
| ---------------------------- | ----------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------ |
| `:logo`                      | `"guides/showcase/images/logo.svg"`                                     | The sidebar shows the logo above the project name.                                               |
| `:favicon`                   | `"guides/showcase/images/favicon.svg"`                                  | The browser tab shows the icon.                                                                  |
| `:cover`                     | `"guides/showcase/images/cover.png"`                                    | The EPUB file has this cover image. The HTML pages do not use it.                                |
| `:assets`                    | `guides/showcase/assets` to `assets`, and `guides/showcase/root` to `.` | The output holds `assets/daily-rates.svg`, which the Rendering page shows, and `docs_config.js`. |
| `:footer`                    | `true`                                                                  | Each page has the footer with its links to `llms.txt` and the EPUB file.                         |
| `:before_closing_head_tag`   | `showcase_head/1`                                                       | Each page has the meta tag `exdoc:autocomplete-limit`, with the content `5`.                     |
| `:before_closing_body_tag`   | `showcase_body/1`                                                       | Each page loads the Mermaid script, which draws the diagram of the Rendering page.               |
| `:before_closing_footer_tag` | A function that returns one paragraph                                   | The footer of each page ends with "EuRent is an example application."                            |

## The version selector

ExDoc reads `docs_config.js` from the directory of the set. No option names
the file. The `:assets` option copies it there.

| Variable       | Value in this set                           | Effect in this set                                                                    |
| -------------- | ------------------------------------------- | ------------------------------------------------------------------------------------- |
| `versionNodes` | `v0.1.0`, the latest, and `v0.0.9`, retired | The sidebar shows a version selector below the project name, with these two versions. |

## The search

| Option    | Value in this set                | Effect in this set                                             |
| --------- | -------------------------------- | -------------------------------------------------------------- |
| `:search` | `Showcase`, `HexDocs`, and `Web` | The search bar has a selector with these three search engines. |

Each search engine of `:search` is a map with these keys.

| Key         | Search engine | Value in this set                      | Effect in this set                                          |
| ----------- | ------------- | -------------------------------------- | ----------------------------------------------------------- |
| `:name`     | All three     | `"Showcase"`, `"HexDocs"`, and `"Web"` | The selector shows the name.                                |
| `:help`     | All three     | One sentence for each                  | The selector shows the sentence below the name.             |
| `:packages` | `HexDocs`     | `[:elixir, :ex_doc]`                   | The search opens hexdocs.pm, for these two packages.        |
| `:url`      | `Web`         | `"https://duckduckgo.com/?q="`         | The search opens this URL, with the search text at its end. |

The `Showcase` search engine has no `:packages` and no `:url`, so it is the
search of ExDoc that runs in the browser.

## The options that the build sets

`build_docs_set/1` in `mix.exs` sets these options for every set.

| Option    | Value in this set | Effect in this set                               |
| --------- | ----------------- | ------------------------------------------------ |
| `:output` | `"doc/showcase"`  | The set is built into this directory.            |
| `:apps`   | `[:eu_rent]`      | ExDoc documents the modules of this application. |

## The options that this set does not set

| Option         | Reason                                                                            |
| -------------- | --------------------------------------------------------------------------------- |
| `:ignore_apps` | The `mix docs` task of ExDoc reads it for an umbrella project. EuRent is not one. |
| `:source_beam` | `ExDoc.generate/4` takes the directories of the compiled modules as an argument.  |

## Related

- [ExDoc options](https://hexdocs.pm/ex_doc/ExDoc.html#module-options), for
  the type and the default of each option
