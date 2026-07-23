# Style Guide

## Heading Style

- Use sentence-style headings for documents.
- Use emoji only for major README sections.
- Keep headings short and descriptive.
- Do not use large HTML layout blocks or decorative animations.

## Entry Syntax

Use this format:

```markdown
- [Project Name](project-url) - Short and factual technical description. `License` `Status`
```

Use a period before markers. Keep descriptions to one sentence.

## Alphabetical Ordering

- Sort resources alphabetically inside each category where practical.
- Standards with common acronyms may be sorted by acronym.
- Keep related official packages together when strict sorting would reduce clarity.

## Capitalization

- Use official project capitalization.
- Use `.NET`, `ASP.NET Core`, `PostGIS`, `GeoJSON`, `GeoPackage`, `CityGML`, and `MapLibre`.
- Use `Shapefile` as a format name unless quoting a project title.

## Punctuation

- Use one sentence per entry.
- End each description with a period before license and status markers.
- Avoid exclamation points.
- Avoid promotional adjectives.

## Status Markers

Common status markers:

- `Active`
- `Archived`
- `Legacy`
- `Unmaintained`
- `Commercial`
- `Native`
- `Wrapper`
- `CLI`
- `Server`
- `JavaScript`
- `Sample`
- `Documentation`
- `Spec`

## License Markers

- Prefer SPDX identifiers such as `MIT`, `BSD-3-Clause`, `Apache-2.0`, `GPL-2.0`, and `LGPL-2.1`.
- Use `Commercial` for proprietary SDKs and services.
- Use `Spec` for standards.
- Use `Documentation` for documentation resources.

## Link Style

- Link to the official repository, official documentation, NuGet package, or standards page.
- Do not link to mirrors unless the official project uses them.
- Do not use URL shorteners.
- Do not include tracking parameters.

## Duplicate Handling

- Avoid duplicate entries across the README.
- If a resource fits several categories, place it in the most useful primary category and mention related usage in prose or the extended guide.
- If two packages belong to the same ecosystem but solve different problems, they may be listed separately.
