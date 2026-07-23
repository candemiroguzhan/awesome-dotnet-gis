# Awesome .NET GIS

> A curated reference for building practical geospatial software with .NET.

[![Awesome](https://awesome.re/badge.svg)](https://awesome.re)
[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)
[![Link check](https://github.com/candemiroguzhan/awesome-dotnet-gis/actions/workflows/links.yml/badge.svg)](https://github.com/candemiroguzhan/awesome-dotnet-gis/actions/workflows/links.yml)
[![Last commit](https://img.shields.io/github/last-commit/candemiroguzhan/awesome-dotnet-gis)](https://github.com/candemiroguzhan/awesome-dotnet-gis/commits/main)
[![PRs welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![GitHub stars](https://img.shields.io/github/stars/candemiroguzhan/awesome-dotnet-gis)](https://github.com/candemiroguzhan/awesome-dotnet-gis/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/candemiroguzhan/awesome-dotnet-gis)](https://github.com/candemiroguzhan/awesome-dotnet-gis/network/members)

This repository collects .NET libraries, frameworks, tools, samples, standards, and learning resources for GIS, spatial databases, web mapping, desktop GIS, raster processing, cloud-native geospatial data, 3D GIS, remote sensing, routing, and GeoAI.

For longer notes, stack recommendations, and interoperability guidance, see [awesome-dotnet-gis.md](awesome-dotnet-gis.md).

## Contents

- [🌍 Geospatial Foundations](#-geospatial-foundations)
- [🧭 Coordinate Systems](#-coordinate-systems)
- [🛰️ Raster and Remote Sensing](#raster-and-remote-sensing)
- [🧩 Vector Data Formats](#-vector-data-formats)
- [🗄️ Spatial Databases](#spatial-databases)
- [🗺️ Mapping](#mapping)
- [🖥️ Desktop GIS Development](#desktop-gis-development)
- [🧱 Map Rendering and Tile Systems](#-map-rendering-and-tile-systems)
- [📐 OGC Standards and Services](#-ogc-standards-and-services)
- [🗺️ GeoServer and Map Server Integration](#geoserver-and-map-server-integration)
- [🏙️ 3D GIS](#3d-gis)
- [☁️ Point Clouds and LiDAR](#point-clouds-and-lidar)
- [🤖 GeoAI](#-geoai)
- [🛣️ Routing and Network Analysis](#routing-and-network-analysis)
- [🔎 Geocoding and Place Search](#-geocoding-and-place-search)
- [☁️ Cloud-Native Geospatial](#cloud-native-geospatial)
- [🧪 Testing](#-testing)
- [⚡ Performance and Benchmarking](#-performance-and-benchmarking)
- [🔄 Serialization](#-serialization)
- [📚 Learning Resources](#-learning-resources)
- [💼 Commercial SDKs](#-commercial-sdks)
- [🕰️ Archived and Legacy Projects](#archived-and-legacy-projects)
- [🤝 Contributing](#-contributing)
- [Maintainer](#maintainer)
- [License](#license)
- [Support](#support)

<a id="geospatial-foundations"></a>

## 🌍 Geospatial Foundations

- [GeographicLib.NET](https://github.com/noelex/GeographicLib.NET) - Pure C# implementation of selected GeographicLib geodesic and coordinate calculations. `MIT`
- [NetTopologySuite](https://github.com/NetTopologySuite/NetTopologySuite) - .NET geometry, topology, predicates, spatial operations, WKT, WKB, and spatial indexes. `BSD-3-Clause` `Active`
- [RBush](https://github.com/viceroypenguin/RBush) - R-tree spatial index implementation for .NET. `MIT` `Active`

<a id="coordinate-systems"></a>

## 🧭 Coordinate Systems

Coordinate transformation changes coordinates between coordinate reference systems. Projection maps curved earth coordinates to a plane. Geodesic calculation measures on an ellipsoid. Datum transformation accounts for differences between reference frames.

- [EPSG Dataset](https://epsg.org/) - Official coordinate reference system registry and dataset. `Terms` `Official`
- [GeographicLib](https://geographiclib.sourceforge.io/) - Geodesic and geoid calculation library used by multiple language bindings. `MIT` `Native`
- [ProjNet](https://github.com/NetTopologySuite/ProjNet4GeoAPI) - .NET coordinate transformation library used with NetTopologySuite workflows. `BSD-2-Clause` `Active`
- [PROJ](https://proj.org/) - Coordinate transformation engine and CRS database used by GDAL and many GIS stacks. `MIT` `Native`
- [SharpProj](https://github.com/AmpScm/SharpProj) - .NET wrapper around the OSGeo PROJ coordinate transformation engine. `Apache-2.0` `Wrapper`

<a id="raster-and-remote-sensing"></a>

## 🛰️ Raster and Remote Sensing

Native GDAL bindings expose GDAL directly. Managed wrappers add .NET-friendly APIs around native components. CLI integration runs tools such as `gdal_translate` from .NET. Pure .NET libraries avoid native GIS dependencies but usually cover a narrower raster scope.

- [GDAL](https://gdal.org/) - Raster and vector geospatial data access library with command-line tools and native APIs. `MIT` `Native`
- [GDAL C# API](https://gdal.org/api/csharp/index.html) - Official GDAL C# binding documentation. `MIT` `Native` `Wrapper`
- [Orfeo ToolBox](https://www.orfeo-toolbox.org/) - Remote sensing processing toolbox commonly integrated from .NET through CLI or services. `Apache-2.0` `CLI`
- [SixLabors ImageSharp](https://github.com/SixLabors/ImageSharp) - Managed .NET image-processing library suitable for non-georeferenced image operations. `Six Labors Split License` `Active`
- [OpenCvSharp](https://github.com/shimat/opencvsharp) - .NET wrapper for OpenCV image-processing and computer-vision workflows. `Apache-2.0` `Wrapper`
- [Cloud Optimized GeoTIFF](https://www.cogeo.org/) - Specification and practice for HTTP range-readable GeoTIFFs. `Spec`

<a id="vector-data-formats"></a>

## 🧩 Vector Data Formats

Shapefile remains widely exchanged but has field-name, encoding, type, file-count, and size limitations. Prefer GeoPackage, FlatGeobuf, GeoParquet, or database-backed formats when modern metadata and larger datasets matter.

- [FlatGeobuf](https://flatgeobuf.org/) - Streaming-friendly binary vector format with spatial indexing. `MIT` `Spec`
- [GeoParquet](https://geoparquet.org/) - Parquet-based columnar geospatial data format. `Spec`
- [NetTopologySuite.IO.Esri](https://github.com/NetTopologySuite/NetTopologySuite.IO.Esri) - Shapefile and Esri binary geometry I/O for NetTopologySuite. `BSD-3-Clause` `Active`
- [NetTopologySuite.IO.GeoJSON](https://github.com/NetTopologySuite/NetTopologySuite.IO.GeoJSON) - GeoJSON serializers for NetTopologySuite using Newtonsoft.Json. `BSD-3-Clause` `Active`
- [OGC GeoPackage](https://www.geopackage.org/) - SQLite-based standard for vector features, tiles, and extensions. `Spec`

<a id="spatial-databases"></a>

## 🗄️ Spatial Databases

Use `Npgsql.NetTopologySuite` for PostgreSQL/PostGIS geometry mapping, EF Core spatial providers for ORM queries, explicit spatial indexes for production workloads, and consistent SRID management at ingestion, storage, and API boundaries.

- [Entity Framework Core Spatial Data](https://learn.microsoft.com/ef/core/modeling/spatial) - Official EF Core spatial mapping documentation. `MIT` `Official`
- [Microsoft.EntityFrameworkCore.SqlServer.NetTopologySuite](https://www.nuget.org/packages/Microsoft.EntityFrameworkCore.SqlServer.NetTopologySuite) - EF Core SQL Server spatial provider integration. `MIT` `Active`
- [Npgsql](https://github.com/npgsql/npgsql) - PostgreSQL driver for .NET. `PostgreSQL` `Active`
- [Npgsql.NetTopologySuite](https://www.nuget.org/packages/Npgsql.NetTopologySuite) - Npgsql plugin for PostGIS geometry and geography mapping with NetTopologySuite. `PostgreSQL` `Active`
- [PostGIS](https://postgis.net/) - Spatial extension for PostgreSQL with geometry, geography, raster, topology, and indexing support. `GPL-2.0` `Active`
- [SpatiaLite](https://www.gaia-gis.it/fossil/libspatialite/index) - Spatial extension for SQLite. `MPL-1.1/GPL-2.0/LGPL-2.1` `Native`

<a id="mapping"></a>

## 🗺️ Mapping

### ASP.NET Core and Backend

- [pg_tileserv](https://github.com/CrunchyData/pg_tileserv) - PostGIS vector tile server used through HTTP from .NET applications. `Apache-2.0` `Server`

### Blazor

- [AzureMapsControl.Components](https://github.com/arnaudleclerc/AzureMapsControl.Components) - Razor component library for using Azure Maps in Blazor applications. `MIT` `Wrapper`
- [Blazor.MapLibre](https://github.com/Yet-another-solution/Blazor.MapLibre) - Blazor component library for MapLibre GL JS maps. `MIT` `Wrapper`
- [LeafletForBlazor](https://github.com/ichim/LeafletForBlazor-NuGet) - Leaflet integration package for Blazor applications. `MIT` `Wrapper`
- [Majorsoft Blazor Maps](https://github.com/majorimi/blazor-components/blob/master/.github/docs/Maps.md) - Blazor Google Maps and Bing Maps components. `MIT` `Wrapper`
- [OpenLayers.Blazor](https://github.com/lolochristen/OpenLayers.Blazor) - Blazor component library wrapping OpenLayers. `MIT` `Wrapper`

### JavaScript Interoperability

These JavaScript libraries are not .NET libraries, but they are commonly used as the frontend visualization layer for .NET GIS systems.

- [CesiumJS](https://github.com/CesiumGS/cesium) - WebGL globe and 3D geospatial visualization engine. `Apache-2.0` `JavaScript`
- [deck.gl](https://github.com/visgl/deck.gl) - WebGL framework for large-scale geospatial visualization layers. `MIT` `JavaScript`
- [Leaflet](https://github.com/Leaflet/Leaflet) - Lightweight JavaScript web mapping library. `BSD-2-Clause` `JavaScript`
- [MapLibre GL JS](https://github.com/maplibre/maplibre-gl-js) - Open-source WebGL vector map rendering library. `BSD-3-Clause` `JavaScript`
- [OpenLayers](https://github.com/openlayers/openlayers) - JavaScript mapping library supporting many OGC and web map sources. `BSD-2-Clause` `JavaScript`

<a id="desktop-gis-development"></a>

## 🖥️ Desktop GIS Development

### WPF

- [HelixToolkit](https://github.com/helix-toolkit/helix-toolkit) - 3D graphics toolkit for WPF and SharpDX-based visualization. `MIT` `Active`
- [Mapsui](https://github.com/Mapsui/Mapsui) - Cross-platform .NET map control supporting WPF, WinForms, Avalonia, MAUI, and more. `MIT` `Active`
- [WebView2](https://learn.microsoft.com/microsoft-edge/webview2/) - Microsoft web control for embedding Leaflet, MapLibre, OpenLayers, or Cesium in desktop .NET apps. `Commercial` `Official`

### Avalonia

- [Avalonia](https://github.com/AvaloniaUI/Avalonia) - Cross-platform .NET UI framework used for desktop GIS applications. `MIT` `Active`

### WinForms

Mapsui supports WinForms. SharpMap and MapWinGIS are listed in the legacy section for maintenance scenarios.


### .NET MAUI

- [.NET MAUI Map Control](https://learn.microsoft.com/dotnet/maui/user-interface/controls/map) - Official .NET MAUI map control documentation. `MIT` `Official`

<a id="map-rendering-and-tile-systems"></a>

## 🧱 Map Rendering and Tile Systems

Tile retrieval downloads tiles from services. Tile rendering draws data into tiles. Map controls manage view state, input, layers, and rendering in an application.

- [BruTile](https://github.com/BruTile/BruTile) - .NET library for tile schemas, tile sources, and tile retrieval. `MIT` `Active`
- [Mapbox Vector Tile Specification](https://github.com/mapbox/vector-tile-spec) - Specification for tiled vector data encoding. `BSD-3-Clause` `Spec`
- [MBTiles Specification](https://github.com/mapbox/mbtiles-spec) - SQLite-based tile package specification. `BSD-3-Clause` `Spec`
- [PMTiles](https://github.com/protomaps/PMTiles) - Single-file cloud-friendly archive format for tiled map data. `BSD-3-Clause` `Spec`

<a id="ogc-standards-and-services"></a>

## 📐 OGC Standards and Services

- [CityGML](https://www.ogc.org/standard/citygml/) - OGC standard for semantic 3D city models. `Spec`
- [GML](https://www.ogc.org/standard/gml/) - OGC Geography Markup Language standard. `Spec`
- [OGC API - Features](https://www.ogc.org/standard/ogcapi-features/) - Modern OGC standard for feature APIs over HTTP. `Spec`
- [OGC API - Tiles](https://www.ogc.org/standard/ogcapi-tiles/) - OGC standard for serving tiles through web APIs. `Spec`
- [OGC SensorThings API](https://www.ogc.org/standard/sensorthings/) - OGC standard for IoT observations, sensors, and features of interest. `Spec`
- [WCS](https://www.ogc.org/standard/wcs/) - OGC Web Coverage Service standard. `Spec`
- [WFS](https://www.ogc.org/standard/wfs/) - OGC Web Feature Service standard. `Spec`
- [WMS](https://www.ogc.org/standard/wms/) - OGC Web Map Service standard. `Spec`

<a id="geoserver-and-map-server-integration"></a>

## 🗺️ GeoServer and Map Server Integration

- [GeoServer](https://github.com/geoserver/geoserver) - Java map server for OGC services and spatial data publishing. `GPL-2.0` `Server`
- [GeoServer REST API](https://docs.geoserver.org/latest/en/user/rest/) - Official REST API documentation for automating GeoServer from .NET over HTTP. `Documentation`
- [MapServer](https://github.com/MapServer/MapServer) - Open-source map rendering engine and OGC service server. `MIT-style` `Server`
- [QGIS Server](https://docs.qgis.org/latest/en/docs/server_manual/) - Server component for publishing QGIS projects through OGC services. `GPL-2.0` `Server`

<a id="3d-gis"></a>

## 🏙️ 3D GIS

- [3D Tiles](https://github.com/CesiumGS/3d-tiles) - OGC community standard for streaming massive heterogeneous 3D geospatial datasets. `Apache-2.0` `Spec`
- [Cesium for Unity](https://github.com/CesiumGS/cesium-unity) - Unity integration for Cesium 3D Tiles and globe rendering. `Apache-2.0` `Unity`
- [CityJSON](https://www.cityjson.org/) - JSON encoding for 3D city models compatible with CityGML concepts. `Spec`
- [glTF](https://www.khronos.org/gltf/) - Khronos 3D asset transmission format used in geospatial pipelines. `Spec`
- [SharpGLTF](https://github.com/vpenades/SharpGLTF) - .NET library for reading, writing, and manipulating glTF files. `MIT` `Active`

<a id="point-clouds-and-lidar"></a>

## ☁️ Point Clouds and LiDAR

- [COPC](https://copc.io/) - Cloud Optimized Point Cloud format based on LAZ and octree organization. `Spec`
- [Entwine](https://github.com/connormanning/entwine) - Point cloud indexing and EPT generation tool. `LGPL-2.1` `CLI`
- [LASzip](https://github.com/LASzip/LASzip) - LAS/LAZ compression library. `LGPL-2.1` `Native`
- [PDAL](https://github.com/PDAL/PDAL) - Point Data Abstraction Library for point cloud translation and processing, typically called from .NET through CLI or services. `BSD-3-Clause` `CLI`
- [Potree](https://github.com/potree/potree) - WebGL point cloud renderer for browser-based visualization. `FreeBSD` `JavaScript`

<a id="geoai"></a>

## 🤖 GeoAI

Advanced GeoAI models are usually Python-first. .NET systems commonly integrate them through REST APIs, gRPC, ONNX export, message queues, or Python subprocesses.

- [ML.NET](https://github.com/dotnet/machinelearning) - .NET machine-learning framework for classical ML and model pipelines. `MIT` `Active`
- [ONNX Runtime](https://github.com/microsoft/onnxruntime) - Cross-platform inference runtime with .NET bindings. `MIT` `Active`
- [pgvector](https://github.com/pgvector/pgvector) - PostgreSQL vector similarity extension for embeddings and spatial RAG architectures. `PostgreSQL` `Active`
- [Semantic Kernel](https://github.com/microsoft/semantic-kernel) - SDK for integrating AI orchestration into .NET applications. `MIT` `Active`
- [TensorFlow.NET](https://github.com/SciSharp/TensorFlow.NET) - .NET bindings for TensorFlow APIs. `Apache-2.0` `Wrapper`
- [TorchSharp](https://github.com/dotnet/TorchSharp) - .NET bindings for PyTorch/libtorch. `BSD-3-Clause` `Wrapper`

<a id="routing-and-network-analysis"></a>

## 🛣️ Routing and Network Analysis

- [GraphHopper](https://github.com/graphhopper/graphhopper) - Java routing engine commonly integrated with .NET through HTTP services. `Apache-2.0` `Server`
- [Itinero](https://github.com/itinero/routing) - .NET routing engine for road-network routing. `MIT` `Active`
- [OSRM](https://github.com/Project-OSRM/osrm-backend) - OpenStreetMap routing engine usually integrated from .NET through HTTP. `BSD-2-Clause` `Server`
- [pgRouting](https://github.com/pgRouting/pgrouting) - PostgreSQL/PostGIS extension for routing and graph analysis. `GPL-2.0` `Database`
- [Valhalla](https://github.com/valhalla/valhalla) - Open-source routing engine and service stack. `MIT` `Server`

<a id="geocoding-and-place-search"></a>

## 🔎 Geocoding and Place Search

Pricing, quotas, and terms change frequently; check each provider before production use.

- [ArcGIS Geocoding Service](https://developers.arcgis.com/documentation/mapping-and-location-services/geocoding/) - Esri geocoding service documentation. `Commercial`
- [Azure Maps Search](https://learn.microsoft.com/azure/azure-maps/how-to-search-for-address) - Microsoft Azure Maps address and place search documentation. `Commercial`
- [Google Geocoding API](https://developers.google.com/maps/documentation/geocoding) - Google Maps geocoding API documentation. `Commercial`
- [HERE Geocoding and Search API](https://www.here.com/docs/bundle/geocoding-and-search-api-developer-guide/page/README.html) - HERE geocoding and place search API documentation. `Commercial`
- [Mapbox Geocoding API](https://docs.mapbox.com/api/search/geocoding/) - Mapbox geocoding API documentation. `Commercial`
- [Nominatim](https://github.com/osm-search/Nominatim) - OpenStreetMap geocoder and search engine. `GPL-2.0` `Server`

<a id="cloud-native-geospatial"></a>

## ☁️ Cloud-Native Geospatial

.NET systems often interact with these formats through HTTP range requests, object storage SDKs, GDAL, DuckDB, Arrow, Parquet libraries, or sidecar services when official .NET GIS libraries are limited.

- [Apache Arrow .NET](https://github.com/apache/arrow-dotnet) - Official .NET implementation for Arrow columnar data interoperability. `Apache-2.0` `Active`
- [GeoArrow](https://github.com/geoarrow/geoarrow) - Specification for geospatial memory layouts on Apache Arrow. `Spec`
- [MinIO .NET SDK](https://github.com/minio/minio-dotnet) - S3-compatible object storage SDK for .NET. `Apache-2.0` `Active`
- [STAC](https://stacspec.org/) - SpatioTemporal Asset Catalog specification for geospatial assets. `Spec`

<a id="testing"></a>

## 🧪 Testing

- [GeoJSON Schema](https://geojson.org/schema/GeoJSON.json) - JSON Schema definition for validating GeoJSON payload structure. `Spec`
- [NetTopologySuite Operation Valid](https://nettopologysuite.github.io/NetTopologySuite/api/NetTopologySuite.Operation.Valid.html) - NetTopologySuite geometry validation API documentation. `Documentation`
- [Testcontainers for .NET](https://github.com/testcontainers/testcontainers-dotnet) - Containerized integration testing library for .NET, useful for PostGIS test databases. `MIT` `Active`

<a id="performance-and-benchmarking"></a>

## ⚡ Performance and Benchmarking

- [BenchmarkDotNet](https://github.com/dotnet/BenchmarkDotNet) - .NET benchmarking library for geometry, serialization, tiling, and query performance tests. `MIT` `Active`
- [NetTopologySuite PreparedGeometry](https://nettopologysuite.github.io/NetTopologySuite/api/NetTopologySuite.Geometries.Prepared.html) - Prepared geometry APIs for repeated spatial predicate evaluation. `Documentation`
- [PostgreSQL EXPLAIN](https://www.postgresql.org/docs/current/using-explain.html) - Official query-plan analysis documentation. `PostgreSQL` `Documentation`

<a id="serialization"></a>

## 🔄 Serialization

- [NetTopologySuite.IO.GeoJSON4STJ](https://www.nuget.org/packages/NetTopologySuite.IO.GeoJSON4STJ/) - System.Text.Json GeoJSON converters for NetTopologySuite. `BSD-3-Clause` `Active`
- [NetTopologySuite.IO.PostGis](https://github.com/NetTopologySuite/NetTopologySuite.IO.PostGis) - PostGIS EWKB and related binary serialization support. `BSD-3-Clause` `Active`
- [NetTopologySuite.IO.ShapeFile](https://github.com/NetTopologySuite/NetTopologySuite.IO.ShapeFile) - Shapefile read/write support for NetTopologySuite. `BSD-3-Clause` `Active`

<a id="learning-resources"></a>

## 📚 Learning Resources

- [A Gentle Introduction to GDAL](https://gdal.org/tutorials/index.html) - Official GDAL tutorials and API guides. `Documentation`
- [Coordinate Systems and Transformations in PROJ](https://proj.org/usage/index.html) - Official PROJ usage documentation. `Documentation`
- [Introduction to PostGIS](https://postgis.net/workshops/postgis-intro/) - Official PostGIS workshop. `Documentation`
- [NetTopologySuite Documentation](https://nettopologysuite.github.io/NetTopologySuite/) - Official NetTopologySuite documentation and API reference. `Documentation`
- [PostGIS in Action](https://www.manning.com/books/postgis-in-action-third-edition) - Spatial database book focused on PostGIS. `Commercial` `Book`

<a id="commercial-sdks"></a>

## 💼 Commercial SDKs

- [ArcGIS Maps SDK for .NET](https://developers.arcgis.com/net/) - Esri commercial SDK for WPF, WinUI, .NET MAUI, and mobile GIS apps. `Commercial`
- [Azure Maps](https://azure.microsoft.com/products/azure-maps/) - Microsoft cloud mapping, routing, search, and geospatial services. `Commercial`
- [DevExpress Map Controls](https://www.devexpress.com/products/net/controls/winforms/map/) - Commercial .NET map controls for DevExpress UI stacks. `Commercial`
- [Telerik UI Map Components](https://www.telerik.com/aspnet-core-ui/map) - Commercial map UI components for Telerik .NET product suites. `Commercial`
- [ThinkGeo](https://thinkgeo.com/) - Commercial .NET GIS SDKs and map controls. `Commercial`

<a id="archived-and-legacy-projects"></a>

## 🕰️ Archived and Legacy Projects

These resources may still be useful for maintenance work or historical context. They are not default recommendations for new systems.

- [DotSpatial](https://github.com/DotSpatial/DotSpatial) - Desktop GIS components and projections for .NET Framework-era applications. `LGPL-2.1` `Legacy`
- [GeoAPI](https://github.com/NetTopologySuite/GeoAPI) - Historical geometry interface project formerly used by .NET spatial libraries. `LGPL-2.1` `Archived`
- [MapWinGIS](https://github.com/MapWindow/MapWinGIS) - ActiveX GIS control and legacy desktop GIS toolkit. `MPL-1.1` `Legacy`
- [SharpMap](https://github.com/SharpMap/SharpMap) - Historically important .NET mapping library with existing deployments. `LGPL-2.1` `Legacy`

<a id="contributing"></a>

## 🤝 Contributing

Contributions are welcome when they improve the reliability and usefulness of the list. Read [CONTRIBUTING.md](CONTRIBUTING.md), [Resource Criteria](docs/RESOURCE-CRITERIA.md), and the [Style Guide](docs/STYLE-GUIDE.md) before opening an issue or pull request.

## Maintainer

Oğuzhan Candemir  
GitHub: <https://github.com/candemiroguzhan>

## License

This curated documentation list is licensed under the [Creative Commons Attribution 4.0 International License](LICENSE). CC BY 4.0 is used because the repository is primarily documentation and curation rather than application source code.

## Support

Use [GitHub Issues](https://github.com/candemiroguzhan/awesome-dotnet-gis/issues) to suggest resources, report broken links, or correct metadata.
