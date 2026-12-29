# WaterIQ Bangladesh — Intelligence v4.0

The complete portable frontend source and bundled assets of the WaterIQ Bangladesh v4.0 website, based on the published deployment of 27 December 2026. This is an independent IGW-inspired demonstration application, not an official IWM product or an operational national forecast.

## Requirements
- A modern web browser: Chrome, Edge, Firefox, or equivalent.
- Any static HTTP web server. Python 3 or Apache (including XAMPP) is sufficient.
- Node.js, npm, PHP, MySQL, and a database server are **not required** to run the supplied version.
- Internet access is required only for optional external map tiles, NASA POWER retrieval, or user-configured GIS/data services. The bundled vector map and demonstration workspaces are local.

Do not open index.html by double-clicking it: some browsers block loading local GeoJSON files and IndexedDB behavior from file:// URLs. Serve the app over HTTP instead.

## Run on Windows (Python)
1. Extract the ZIP into any folder, such as C:\\WaterIQ_Bangladesh_v4.
2. Open the extracted WaterIQ_Bangladesh_v4 folder, containing this README and the dist folder.
3. Double-click START_WINDOWS.bat (requires Python 3), or open Command Prompt in this directory and run:

   ```cmd
   py -3 -m http.server 8000 --bind 127.0.0.1 --directory dist
   ```

   If the Windows Python launcher is not installed but Python is available, use:

   ```cmd
   python -m http.server 8000 --bind 127.0.0.1 --directory dist
   ```

4. Open http://127.0.0.1:8000/ in your browser. Leave the terminal running. Press Ctrl+C to stop the server.

## Run using XAMPP (Windows)
1. Extract the ZIP.
2. Create C:\\xampp\\htdocs\\wateriq (adjust to your actual XAMPP installation path).
3. Copy the **contents of the dist folder** into that wateriq folder. Confirm that C:\\xampp\\htdocs\\wateriq\\index.html exists.
4. Open the XAMPP Control Panel and start **Apache**. MySQL is not needed.
5. Open http://localhost/wateriq/ in your browser (adjust the port if Apache is configured differently).

## Run on Linux or macOS
Open a terminal in the extracted project folder and run:

```bash
python3 -m http.server 8000 --bind 127.0.0.1 --directory dist
```

Then open http://127.0.0.1:8000/ in your browser. Alternatively, run `bash START_LINUX_MAC.sh`.

## Source code layout

| File/folder | Purpose |
|---|---|
| dist/index.html | Main application shell, navigation, markup and bundled script/style loading |
| dist/style.css | Core user interface, responsive layout and print rules |
| dist/app.js | Main national GIS atlas, station observations, thematic panels and base navigation |
| dist/studio.js | Data Studio, local storage, format import/export, QA, spatial operations and backups |
| dist/studio.css | Data Studio and modelling workbench styles |
| dist/model-lab.js | MIKE SHE and MODFLOW workbenches, model inputs, calibration, water budget, results explorer |
| dist/enhance.js | GIS styles, overlay management, filters, attribute operations and GeoTIFF/COG support |
| dist/enterprise.js | Executive command centre, projects, risks, operational registers, analytics and reporting |
| dist/enterprise.css | Enterprise UI styles |
| dist/intelligence.js | Structured field collection, remote data retrieval, pipeline, IDW, scenario comparison, pumping test, allocation and evidence packages |
| dist/intelligence.css | Data Intelligence UI styles |
| dist/data/ | Bundled Bangladesh atlas GeoJSON: 64 districts, 8 divisions, regional countries and rivers |
| dist/vendor/ | Bundled OpenLayers, SheetJS, Turf, shpjs, shp-write and JSZip source/distribution assets and notices |

The static app runs directly from these files. No build step is required.

## Data and modelling
- Demo observations, projects and scenarios are illustrative, not validated monitoring or officially approved budgets.
- Use Field Data Collection or Data Studio to add new data. Input validation and provenance metadata support review but are not official verification.
- Data Studio datasets use browser IndexedDB. Other workspace settings and register records use browser localStorage. The storage is tied to the browser and site origin. Local data from the hosted edition is **not** embedded in this package; transfer your own data through the workspace backup/export tools.
- NASA POWER requests daily point meteorological data with user-supplied location and dates. Its gridded model-derived data is not official BMD or BWDB station data. The external connector also supports authorized HTTPS CSV/JSON/GeoJSON endpoints where browser CORS permits.
- The MODFLOW workbench prepares conceptual structured groundwater flow input files for selected supported packages. Run the actual USGS numerical solver externally; a representative package passed the external solver test in the earlier development stage. External-only packages and converted binary output workflows must be handled outside the web app.
- MIKE SHE workbench prepares project metadata, data and modelling inputs. Native licensed MIKE SHE simulation is not embedded.
- Pumping test, IDW, seasonal water balance, allocation, and scenario analysis are screening/interpretation tools. Subject-matter review and validated source data are necessary before operational use.
- There is no shared multi-user backend, authenticated institutional workflow, or direct live IWM/BWDB/BMD database connection in the supplied version.

## Production deployment considerations
Host over HTTPS, protect confidential data, implement an authenticated server-side API and database (for example PostgreSQL/PostGIS), configure approved GeoServer layers, and connect licensed/external numerical model engines where appropriate. Validate data licences, access permissions, model outputs and security before organizational use.

## Reference and attribution
- OpenLayers: https://openlayers.org/ — included licence in dist/vendor.
- Natural Earth country and river data: https://www.naturalearthdata.com/ (public domain).
- geoBoundaries Bangladesh ADM1/ADM2 (BBS/OCHA ROAP, CC BY 3.0 IGO): https://www.geoboundaries.org/ and https://data.humdata.org/dataset/administrative-boundaries-of-bangladesh-as-of-2015. Generalized for the browser atlas.
- NASA POWER daily API: https://power.larc.nasa.gov/docs/services/api/temporal/daily/
- USGS MODFLOW 6: https://www.usgs.gov/software/modflow-6-usgs-modular-hydrologic-model
- USGS pumping test method: https://pubs.usgs.gov/of/2002/ofr02197/documentation.pdf
- Preserve the bundled third-party notices and licence files in dist/vendor.

## Export notes
All application HTML, CSS, JavaScript, data and vendor assets in this source distribution are the files from the v4.0 deployment. Run scripts and this README were added for local use. Site-specific ChatGPT hosting identity metadata has been omitted; this does not affect local operation. No private credentials or browser-stored user records are included.
