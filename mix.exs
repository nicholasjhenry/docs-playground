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
      ]
    ]
  end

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

    options =
      Keyword.merge(
        [apps: [config[:app]], formatters: ["html"], output: output],
        set_config[:docs]
      )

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
