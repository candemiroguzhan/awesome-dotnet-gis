# Contributing

Thank you for helping improve Awesome .NET GIS. This repository is a curated technical reference, so submissions should be useful, verifiable, and concise.

## Before You Submit

- Add resources to the most specific correct category.
- Use official project links, official documentation, NuGet pages, or primary source repositories.
- Avoid duplicates.
- State whether the resource is open-source or commercial.
- Confirm that links work.
- Avoid purely promotional submissions.
- Use concise factual descriptions.
- Submit one logical resource group per pull request where possible.

Read:

- [Resource Criteria](docs/RESOURCE-CRITERIA.md)
- [Style Guide](docs/STYLE-GUIDE.md)
- [Extended Guide](awesome-dotnet-gis.md)

## Entry Format

```markdown
- [Project Name](project-url) - Short and factual technical description. `License` `Status`
```

Example:

```markdown
- [NetTopologySuite](https://github.com/NetTopologySuite/NetTopologySuite) - .NET geometry and topology library implementing OGC Simple Features concepts. `BSD-3-Clause` `Active`
```

## Pull Request Checklist

- [ ] The resource is related to .NET and geospatial development.
- [ ] The link works.
- [ ] The resource is in the correct category.
- [ ] The description is factual and concise.
- [ ] The license or commercial status is included.
- [ ] The entry is not duplicated.
- [ ] The Markdown formatting is correct.
- [ ] Archived, legacy, commercial, native, wrapper, CLI, or server status is labeled where relevant.
- [ ] Documentation pages were updated when the change affects contribution rules or style.

## Maintenance Status

Use clear markers:

- `Active` for maintained projects with recent evidence of activity.
- `Archived` for repositories explicitly archived by the host.
- `Legacy` for older projects that may still be useful but are not default choices for new systems.
- `Unmaintained` only when there is clear evidence.
- `Commercial` for paid, proprietary, or account-based SDKs and services.

## Local Link Check

Run:

```powershell
./scripts/check-links.ps1
```

The script uses an established Markdown link checker instead of a custom crawler.
