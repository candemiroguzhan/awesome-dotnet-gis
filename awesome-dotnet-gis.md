# Awesome .NET GIS - Extended Guide

This document complements the concise list in [README.md](README.md). It adds selection guidance, implementation notes, interoperability patterns, and practical reference stacks for .NET geospatial systems.

## Library Selection Guidance

Start with the data model and deployment target:

- For geometry operations, predicates, overlays, WKT, WKB, and spatial indexing in managed .NET, use NetTopologySuite first.
- For coordinate reference system transformations, use ProjNet for managed .NET workflows and PROJ/GDAL when native CRS databases, grid shifts, and production-grade transformations are required.
- For raster and format-heavy processing, prefer GDAL or tools built on GDAL. Pure .NET image libraries are useful for image manipulation but do not replace geospatial raster metadata, CRS, tiling, or reprojection support.
- For spatial persistence, use PostgreSQL/PostGIS with Npgsql and NetTopologySuite integration unless project constraints require SQL Server spatial types, SQLite/SpatiaLite, or GeoPackage.
- For browser visualization, use JavaScript mapping engines such as Leaflet, OpenLayers, MapLibre GL JS, CesiumJS, or deck.gl with ASP.NET Core APIs and Blazor JavaScript interop.
- For desktop map controls, evaluate Mapsui first for modern cross-platform .NET UI stacks. Treat legacy controls as maintenance choices unless they match existing architecture.

## Suggested Technology Stacks

These are reference architectures, not mandatory stacks.

### ASP.NET Core Web GIS API

```text
ASP.NET Core
Entity Framework Core
Npgsql
PostGIS
NetTopologySuite
GeoJSON
Docker
```

Use this stack for spatial CRUD APIs, map filtering, GeoJSON endpoints, and PostGIS-backed business applications. Keep SRIDs explicit in database schema and validate geometry at API boundaries.

### WPF Desktop GIS

```text
.NET
WPF
MVVM
Mapsui or custom renderer
BruTile
NetTopologySuite
GDAL
```

Use WPF when Windows desktop integration, hardware access, or established enterprise UI patterns matter. Use GDAL through native bindings or CLI calls for raster and format conversion.

### Avalonia Cross-Platform GIS

```text
.NET
Avalonia
Mapsui
NetTopologySuite
GDAL
```

Use Avalonia for Linux, Windows, and macOS desktop clients. Validate native dependency packaging early, especially for GDAL and projection data.

### Blazor Web GIS

```text
Blazor
ASP.NET Core
Leaflet or MapLibre through JavaScript interoperability
PostGIS
NetTopologySuite
```

Use Blazor for .NET-centric web applications that need mapping UI. Keep heavy rendering in proven JavaScript map engines and expose clean .NET service boundaries.

### 3D GIS Platform

```text
ASP.NET Core
PostGIS
CesiumJS
3D Tiles
CityGML or CityJSON
GDAL
```

Use this stack for city models, terrain, photogrammetry, and digital twin viewers. Prepare 3D Tiles and glTF assets offline or with specialized services, then serve metadata and access control from ASP.NET Core.

### GeoAI Platform

```text
ASP.NET Core
Python FastAPI model service
PostGIS
pgvector
ONNX Runtime where applicable
RabbitMQ or another message broker
```

Use this split when model training or inference code is Python-first. Keep .NET responsible for application APIs, identity, orchestration, durable data, and operational integration.

## Common Interoperability Patterns

- REST APIs: Use for GeoServer, MapServer, routing engines, geocoders, and Python model services.
- gRPC: Use for internal high-throughput spatial services with stable schemas.
- CLI execution: Use for GDAL, PDAL, Orfeo ToolBox, and other mature geospatial tools when no maintained .NET API exists.
- Message queues: Use for long-running raster conversion, tiling, remote-sensing, and GeoAI batch jobs.
- Object storage: Use S3-compatible or Azure Blob storage for COG, PMTiles, GeoParquet, STAC assets, and large exports.
- Database integration: Push spatial filtering, indexing, and joins into PostGIS or SQL Server when practical instead of transferring large geometry sets to application memory.

## Native Versus Managed Dependencies

Managed .NET packages are easier to deploy and test, but many geospatial workloads rely on mature native libraries. GDAL, PROJ, PDAL, OpenCV, libvips, and LASzip require careful packaging across Windows, Linux, containers, and CI runners.

Use managed libraries for:

- Geometry predicates and overlays.
- API serialization.
- Business-rule validation.
- Lightweight desktop rendering.
- Unit-testable spatial logic.

Use native tools or services for:

- Complex raster conversion and reprojection.
- Cloud Optimized GeoTIFF generation.
- LiDAR and point-cloud processing.
- Remote-sensing pipelines.
- CRS transformations requiring grid files.
- High-volume format conversion.

## Deployment Considerations

- Containerize native GIS dependencies when possible.
- Pin GDAL and PROJ versions for reproducible builds.
- Include projection grid data when datum transformations require it.
- Avoid loading entire raster or point-cloud files into memory.
- Use background workers for tiling, reprojection, classification, and indexing jobs.
- Store generated tiles and cloud-native assets outside the application container.
- Test production-like spatial indexes and query plans with real data volumes.

## Licensing Considerations

This repository labels licenses where practical, but contributors must verify licensing before production use. Watch for:

- Copyleft libraries such as GPL or LGPL.
- Commercial SDK runtime licensing.
- Tile provider and geocoding API terms.
- Data licensing for basemaps, imagery, boundaries, and OpenStreetMap-derived products.
- Native dependency redistribution terms.

## Cross-Platform Considerations

- WPF and WinForms are Windows-focused.
- Avalonia and .NET MAUI can be cross-platform, but GIS native dependency packaging still needs validation.
- Browser map rendering gives the broadest client reach but moves rendering concerns into JavaScript.
- Unity is suitable for interactive 3D GIS and simulation but adds engine-specific deployment and licensing considerations.
- Server-side GIS workloads should be tested on the same OS and container base image used in production.

## Category Notes

### Core Geometry and Spatial Types

NetTopologySuite should be the default managed geometry library for most .NET GIS systems. It supports OGC Simple Features concepts, spatial predicates, topology operations, spatial indexes, WKT, WKB, and coordinate sequences. GeoAPI is useful only for historical context.

### Coordinate Reference Systems and Transformations

ProjNet is convenient for managed coordinate transformations. PROJ is the deeper production engine when grid shifts and authoritative CRS database behavior matter. GeographicLib handles geodesic and geoid calculations rather than general GIS projection workflows.

### GDAL and Raster Processing

Use GDAL for GeoTIFF, COG generation, raster metadata, raster reprojection, raster statistics, DEM processing, and broad format conversion. In .NET projects, the safest production pattern is often a small wrapper around pinned GDAL CLI commands or a containerized processing service.

### Vector Data Formats

Use GeoJSON for APIs and lightweight interoperability, GeoPackage for portable SQLite-backed exchange, FlatGeobuf for streaming binary vector data, GeoParquet for analytics, and WKT/WKB for database and diagnostic workflows. Treat Shapefile as an exchange format with legacy constraints.

### Spatial Databases

For PostgreSQL/PostGIS, combine Npgsql, Npgsql.NetTopologySuite, EF Core provider support where appropriate, and explicit GiST/SP-GiST indexes. Keep SRID assumptions documented in migrations and validate incoming geometries before persistence.

### Web GIS and Mapping

ASP.NET Core is well suited for GeoJSON, vector-tile metadata, OGC-style APIs, authentication, business logic, and integration with PostGIS. Let mature web mapping libraries handle pan, zoom, styling, hit testing, and WebGL rendering in the browser.

### Desktop GIS Development

Mapsui is the most practical starting point for modern .NET desktop map controls. WPF can embed web maps through WebView2. Avalonia can use native controls or WebView-based strategies. WinForms and SharpMap are usually maintenance-oriented choices.

### Map Rendering and Tile Systems

BruTile handles tile schemas and retrieval. Map controls such as Mapsui manage user interaction and display. Tile servers such as Martin, pg_tileserv, and TileServer GL render or serve tile data. Keep these responsibilities separate in architecture.

### OGC Standards and Services

OGC standards define behavior and interchange formats. GeoServer, MapServer, QGIS Server, and similar software implement service endpoints. .NET applications usually consume these services over HTTP or publish compatible APIs.

### GeoServer and Map Server Integration

Prefer documented REST and OGC HTTP APIs over unverified .NET packages. Generate small typed clients where needed, but avoid pretending that a server has official .NET bindings when it does not.

### 3D GIS and Digital Twins

3D GIS systems usually combine .NET backends with CesiumJS, Unity, glTF, 3D Tiles, CityGML, CityJSON, point clouds, and object storage. SharpGLTF is useful for .NET-side glTF processing, while CesiumJS and Cesium for Unity handle visualization.

### Point Clouds and LiDAR

PDAL, Entwine, LASzip, COPC, and Potree are usually integrated through CLI, services, or web clients. They do not generally provide official managed .NET APIs, so isolate execution, logging, and failure handling.

### Remote Sensing and Image Processing

Use GDAL and Orfeo ToolBox for geospatial raster workflows. Use OpenCV wrappers, ImageSharp, or NetVips for supporting image-processing tasks, not as complete replacements for GIS raster tooling.

### GeoAI and Machine Learning

ML.NET, ONNX Runtime, TorchSharp, TensorFlow.NET, Semantic Kernel, and pgvector can participate in GeoAI systems. For advanced segmentation, detection, embeddings, or foundation models, expect Python-first workflows and define stable service boundaries.

### Routing and Network Analysis

Itinero is a native .NET routing engine. GraphHopper, OSRM, and Valhalla are external routing engines commonly integrated through HTTP. pgRouting keeps graph analysis close to PostGIS data.

### Geocoding and Place Search

Nominatim can be self-hosted for OpenStreetMap-based search. Google, Azure Maps, HERE, Mapbox, and ArcGIS provide commercial APIs with changing pricing and usage terms. Do not hard-code provider assumptions in application architecture.

### Cloud-Native Geospatial

COG, STAC, GeoParquet, FlatGeobuf, PMTiles, vector tiles, and cloud object storage are common in modern pipelines. .NET may interact through generic HTTP, storage SDKs, Parquet/Arrow libraries, GDAL, DuckDB, or specialized services.

### Testing and Validation

Use NetTopologySuite geometry validation, GeoJSON schema checks, coordinate tolerance assertions, integration tests with containerized PostGIS, and test datasets that include invalid, empty, mixed-SRID, and edge-case geometries.

### Performance and Benchmarking

Benchmark geometry algorithms with BenchmarkDotNet. Use prepared geometries and spatial indexes for repeated predicates. Read rasters by block/window. Inspect database query plans with realistic spatial indexes and bounding-box prefilters.

### Serialization

Match serializer packages to the application serializer. Use GeoJSON4STJ for System.Text.Json, NetTopologySuite.IO.GeoJSON for Newtonsoft.Json, and WKT/WKB readers and writers for diagnostic, database, and interoperability tasks.
