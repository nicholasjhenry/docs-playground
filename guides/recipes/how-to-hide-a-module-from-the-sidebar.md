# How to hide a module from the sidebar and keep its page

This guide builds a documentation set that has a page for
`EuRent.Rentals.CarGroup` and no entry for it in the sidebar. ExDoc has no
option for this, so the set hides the entry with CSS.

## Prerequisites

- ExDoc 0.40.5. The CSS selector depends on the HTML of the sidebar in that
  version.
- The `docs_sets/0` function in `mix.exs`, which holds one entry for each
  documentation set.
- A browser that supports the CSS `:has()` selector.

## Steps

### 1. Add the set

Add an entry to `docs_sets/0`:

```elixir
unlisted: [
  title: "EuRent Unlisted",
  audience: "People who reach the car group page by a link only.",
  docs: [
    before_closing_head_tag: fn
      :html ->
        """
        <style>
          #sidebar li:has(> a[href="EuRent.Rentals.CarGroup.html"]) { display: none; }
        </style>
        """

      _formatter ->
        ""
    end
  ]
]
```

### 2. Build the set

```bash
mix docs.unlisted
```

## Verify

Open `doc/unlisted/EuRent.Rentals.html`. The sidebar lists six modules, and
`EuRent.Rentals.CarGroup` is not one of them.

Open `doc/unlisted/EuRent.Rentals.CarGroup.html`. The page of the module
shows.

## Variations

### More than one module

Add one selector for each module, with a comma between the selectors:

```css
#sidebar li:has(> a[href="EuRent.Rentals.CarGroup.html"]),
#sidebar li:has(> a[href="EuRent.Rentals.RentalPeriod.html"]) { display: none; }
```

### A module that must not show anywhere

The CSS hides the sidebar entry only. The module still shows in the search
results, on the API reference page, and in the Markdown and EPUB formats. To
remove a module from a set in full, use `:filter_modules`.

## See Also

- [How to include a module and the modules under it](how-to-include-a-module-and-the-modules-under-it.md)
- [The appearance options of ExDoc](../showcase/configuration.md)
