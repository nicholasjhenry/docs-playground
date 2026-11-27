defmodule EuRent.MixProject do
  use Mix.Project

  def project do
    [
      app: :eu_rent,
      version: "0.1.0",
      elixir: "~> 1.20",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:ex_doc, "~> 0.40", only: :dev, runtime: false}
    ]
  end

  # `mix docs` builds every documentation set, and `mix docs.<set>` builds one.
  defp aliases do
    one_set = for {set, _} <- docs_sets(), do: {:"docs.#{set}", fn _args -> build_docs([set]) end}

    [docs: fn _args -> build_docs(Keyword.keys(docs_sets())) end] ++ one_set
  end

  # Each documentation set is built into `doc/<set>/`.
  #
  #   * `:title` - the project name ExDoc shows in the set
  #   * `:audience` - who the set is for, shown on the `doc/index.html` page
  #   * `:docs` - the ExDoc options of the set, as the `:docs` key of a project takes them
  defp docs_sets do
    [
      handbook: [
        title: "EuRent Handbook",
        audience: "People who learn EuRent, or who complete a task with it.",
        docs: [
          main: "getting-started",
          api_reference: false,
          filter_modules: fn _module, _metadata -> false end,
          extra_section: "Guides",
          extras: [
            "guides/handbook/getting-started.md",
            "guides/handbook/how-to-compare-car-group-prices.md"
          ],
          groups_for_extras: [Tutorials: ~r/getting-started/, "How-to guides": ~r/how-to-/]
        ]
      ],
      api: [
        title: "EuRent API",
        audience: "Developers who call EuRent from their own code.",
        docs: [
          main: "overview",
          filter_modules: fn _module, metadata -> metadata[:audience] == :public end,
          extras: ["guides/api/overview.md"],
          groups_for_modules: component_groups()
        ]
      ],
      internals: [
        title: "EuRent Internals",
        audience: "Maintainers who change EuRent.",
        docs: [
          main: "architecture",
          extras: ["guides/internals/architecture.md", "README.md"],
          groups_for_modules: component_groups()
        ]
      ],
      showcase: [
        title: "EuRent Showcase",
        audience: "People who want to see every ExDoc option in use.",
        docs: &showcase_docs/0
      ]
    ]
  end

  # Sets every option of ExDoc. `guides/showcase/configuration.md` describes
  # each one. `build_docs_set/1` adds `:apps` and `:output`.
  defp showcase_docs do
    [
      # The project
      description: "Every configuration option of ExDoc, set in one documentation set.",
      authors: ["The EuRent maintainers"],
      language: "en-GB",
      proglang: :elixir,
      homepage_url: "https://example.com/eu_rent",
      canonical: "https://example.com/eu_rent/docs/showcase",

      # The source links
      source_url: "https://example.com/eu_rent",
      source_ref: "v0.1.0",
      source_url_pattern: "https://example.com/eu_rent/blob/v0.1.0/%{path}#L%{line}",

      # The formats
      formatters: ["html", "markdown", "epub"],
      markdown_processor: {ExDoc.Markdown.Earmark, [footnotes: true]},

      # The pages
      main: "configuration",
      api_reference: true,
      api_reference_noindex: true,
      extra_section: "Showcase",
      extras: [
        "guides/showcase/configuration.md",
        "guides/showcase/rendering.md",
        "guides/showcase/cheatsheet.cheatmd": [
          filename: "eu-rent-cheatsheet",
          title: "Cheatsheet",
          source: "guides/showcase/cheatsheet.cheatmd",
          search_data: [
            %{anchor: "booking", title: "Book a rental", type: "cheatsheet", body: "book/3"},
            %{
              anchor: "pricing",
              title: "Quote a rental",
              type: "cheatsheet",
              body: "quote_rental/1"
            }
          ]
        ],
        "guides/showcase/notebook.livemd": [title: "Notebook"],
        "guides/showcase/notice.txt": [title: "Notice"],
        "ExDoc options": [url: "https://hexdocs.pm/ex_doc/ExDoc.html#module-options"],
        "Mix docs task": [url: "https://hexdocs.pm/ex_doc/Mix.Tasks.Docs.html"]
      ],
      groups_for_extras: [
        Reference: ~r/configuration/,
        "Page formats": ~r/rendering|cheatsheet|notebook|notice/,
        ExDoc: ~r"https://hexdocs.pm/"
      ],
      redirects: %{
        "options" => "configuration",
        "mermaid" => "rendering#a-mermaid-diagram"
      },

      # The modules
      #
      # The two regexes below match different forms of a module name.
      # `:filter_modules` matches the atom as a string, which has the `Elixir.`
      # prefix: "Elixir.EuRent.Rentals". `:groups_for_modules` matches the name
      # as the documentation shows it, with no prefix: "EuRent.Rentals".
      filter_modules: ~r/^Elixir\.EuRent\./,
      groups_for_modules: [
        "Public modules": [
          EuRent.Rentals,
          EuRent.Rentals.Rental,
          EuRent.Pricing,
          "EuRent.Pricing.Quote"
        ],
        "Internal modules": ~r/^EuRent\./
      ],
      nest_modules_by_prefix: [EuRent.Rentals, EuRent.Pricing],

      # The functions and the types of a module
      groups_for_docs: [
        Booking: &(&1[:section] == :booking),
        Quoting: &(&1[:section] == :quoting)
      ],
      default_group_for_doc: fn metadata ->
        if metadata[:section] == :lookup do
          [title: "Lookups", description: "Functions that return fixed data."]
        end
      end,
      annotations_for_docs: fn metadata ->
        if unit = metadata[:unit], do: ["unit: #{unit}"], else: []
      end,

      # The links
      deps: [elixir: "https://hexdocs.pm/elixir/1.20.5/"],
      skip_code_autolink_to: ["EuRent.Pricing.quote_rental/1"],
      skip_undefined_reference_warnings_on: ["guides/showcase/rendering.md"],

      # The appearance
      logo: "guides/showcase/images/logo.svg",
      favicon: "guides/showcase/images/favicon.svg",
      cover: "guides/showcase/images/cover.png",
      assets: %{"guides/showcase/assets" => "assets", "guides/showcase/root" => "."},
      footer: true,
      before_closing_head_tag: &showcase_head/1,
      before_closing_body_tag: &showcase_body/1,
      before_closing_footer_tag: fn :html -> "<p>EuRent is an example application.</p>" end,

      # The search
      search: [
        %{name: "Showcase", help: "Search this documentation set"},
        %{
          name: "HexDocs",
          help: "Search Elixir and ExDoc on HexDocs",
          packages: [:elixir, :ex_doc]
        },
        %{name: "Web", help: "Search the web", url: "https://duckduckgo.com/?q="}
      ]
    ]
  end

  defp showcase_head(:html) do
    """
    <meta name="exdoc:autocomplete-limit" content="5">
    <style>.sidebar .sidebar-projectName { letter-spacing: 0.02em; }</style>
    """
  end

  defp showcase_head(_formatter), do: ""

  # Draws each `mermaid` code block, as the README of ExDoc describes.
  defp showcase_body(:html) do
    """
    <script defer src="https://cdn.jsdelivr.net/npm/mermaid@10.2.3/dist/mermaid.min.js"></script>
    <script>
      let initialized = false;

      window.addEventListener("exdoc:loaded", () => {
        if (!initialized) {
          mermaid.initialize({
            startOnLoad: false,
            theme: document.body.className.includes("dark") ? "dark" : "default"
          });
          initialized = true;
        }

        let id = 0;
        for (const codeEl of document.querySelectorAll("pre code.mermaid")) {
          const preEl = codeEl.parentElement;
          const graphDefinition = codeEl.textContent;
          const graphEl = document.createElement("div");
          const graphId = "mermaid-graph-" + id++;
          mermaid.render(graphId, graphDefinition).then(({svg, bindFunctions}) => {
            graphEl.innerHTML = svg;
            bindFunctions?.(graphEl);
            preEl.insertAdjacentElement("afterend", graphEl);
            preEl.remove();
          });
        }
      });
    </script>
    """
  end

  defp showcase_body(_formatter), do: ""

  defp component_groups do
    [Rentals: ~r/^EuRent\.Rentals/, Pricing: ~r/^EuRent\.Pricing/]
  end

  defp build_docs(sets) do
    Mix.Task.run("compile")
    {:ok, _} = Application.ensure_all_started(:ex_doc)

    warned = Enum.filter(sets, &build_docs_set/1)
    write_docs_index()

    if warned != [] do
      Mix.raise("ExDoc gave warnings for: #{Enum.join(warned, ", ")}")
    end
  end

  # Returns true where ExDoc gave a warning for the set.
  defp build_docs_set(set) do
    config = Mix.Project.config()
    set_config = Keyword.fetch!(docs_sets(), set)
    output = Path.join("doc", to_string(set))

    # A set gives its options as a keyword list, or as a function that is
    # called here, after the project is compiled.
    set_docs =
      case set_config[:docs] do
        docs when is_function(docs, 0) -> docs.()
        docs -> docs
      end

    options =
      Keyword.merge([apps: [config[:app]], formatters: ["html"], output: output], set_docs)

    File.rm_rf!(output)

    # `apply/3` keeps mix.exs free of a compile-time reference to ExDoc, which
    # is a dependency of the dev environment only.
    generated =
      apply(ExDoc, :generate, [
        set_config[:title],
        config[:version],
        [Mix.Project.compile_path()],
        options
      ])

    Mix.shell().info([:green, "Built the #{set} set at #{output}/index.html"])
    Enum.any?(generated, & &1.warned?)
  end

  # Writes `doc/index.html`, the page that links to each documentation set.
  defp write_docs_index do
    items =
      for {set, set_config} <- docs_sets() do
        """
              <li><a href="#{set}/index.html">#{set_config[:title]}</a> — #{set_config[:audience]}</li>
        """
      end

    File.write!("doc/index.html", """
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="utf-8">
        <title>EuRent documentation</title>
      </head>
      <body>
        <h1>EuRent documentation</h1>
        <ul>
    #{items}    </ul>
      </body>
    </html>
    """)
  end
end
