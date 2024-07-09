Raw NWM data is available in a netCDF format, with the files organized in a specific directory structure and file names following a specific convention.

# What evaluation declaration is required to read raw NWM data?

In all cases, whether via NWC D-Store or filesystem or s3 or nomads, a `reference_dates` range is required in the declaration so that the WRES software can set the scope of requests to open and read datasets.

The `interface` must also be specified. Interface options starting with `nwm` are short-hand for exact netCDF blob layouts with particular attributes. While extensive testing has been done of the “streamflow” `variable`, other variables can be declared as long as they were packed into the netCDF data the same way as the streamflow data. To get a list of variables available in a particular dataset, download a sample netCDF and run the tool `ncdump` to obtain the header. For example, visit https://nomads.ncep.noaa.gov/pub/data/nccf/com/nwm/prod/ and go to one of the available dates and datasets, download a netCDF, use `ncdump -h [netCDF file]` to see variables. As of WRES 4.1, the reader assumes a 32-bit integer value packed by either a 32-bit float or 64-bit double scale and offset value. The enumeration of available `interface` strings are found in the YAML (as of WRES Release 6.14) schema:

https://github.com/NOAA-OWP/wres/blob/master/wres-config/nonsrc/schema.yml (search for `SourceInterfaceEnum`).

The `variable` for the sources must be declared, as it defines verbatim the data variable to be obtained from the netCDF.

The path is a prefix up until the point where the netCDF blob layout changes, which is the `nwm.yyyyMMdd` directory/folder/bucket. The date ranges from the issued datetimes combined with the `interface` short-hand is used to fill out the remainder of the paths for all blobs. The `feature_id` variable must exist in the netCDF blobs. The variable specified by the user in the declaration `variable` tag will be requested verbatim, so this variable must exist in the netCDF. The `units` attribute must exist for the variable in the netCDF. The features WRES requests from the dataset will be found from the WRES project declaration’s `features` tag, either directly from an NWM feature id declared or indirectly from the WRES feature correlations that WRES is aware of.

As of WRES 4.1, short-range, medium-range deterministic, medium-range ensemble, long-range, and analysis-and-assimilation have been made available. The analyses are less straightforward to configure than the others and (up through and including WRES 4.1) have a known issue where the reference datetime ingested is the reference datetime of the forecasts it is associated with rather than the reference datetime in the data.

# Are there example declarations available?

Below are examples of declaring the use of raw NWM data in a netCDF format.

## Example use of the filesystem

    <code class="yaml">
    predicted:
      label: NWM Short Range
      sources:
        - uri: file:///path/to/nwm/2.1
          interface: nwm short range channel rt conus
      variable: streamflow
    </code>

## Example use of the NWC’s D-Store aka Data Store

The NWC D-Store is only available to machine one the NWC network, including the Central OWP WRES (COWRES). Data available are as follows (the D-Store URL is omitted; if you should have access to it or are using the COWRES, then see the NOAA VLab WRES User Support project, to which you should also have access, for the URL to use):

https://[omitted D-Store URL]/nwm/1.1 has data (apparently) from 2017-08-15 through 2017-10-31  
https://[omitted D-Store URL]/nwm/1.2 has data (apparently) from 2018-03-01 through 2019-06-19  
https://[omitted D-Store URL]/nwm/2.0 has data (apparently) from 2019-06-19 through 2021-04-20  
https://[omitted D-Store URL]/nwm/2.1 has data (apparently) from 2021-04-20 through 2022-06-28.  
https://[omitted D-Store URL]/nwm/2.2 has data (apparently) from 2022-06-28 through 2023-09-20.  
https://[omitted D-Store URL]/nwm/3.0 has data (apparently) from 2023-08-17 through the present (overlaps with 2.2; official cutover was 2023-09-20)

In the examples below, only the CONUS data is evaluated. However, `interface` options are also available for **Puerto Rico**, **Hawaii**, and **Alaska**. Please review the schema at the link provided above for a complete listing. Alternatively, visit the WRES GUI and scan the options for the **Sources** **Type** for a data source.

#### Example declaration for NWM short-range forecasts

```yml
    predicted:
      label: NWM Short Range
      sources:
        - uri: https://[omitted D-Store URL]/nwm/3.0
          interface: nwm short range channel rt conus
      variable: streamflow
```

#### Example declaration for NWM single-valued, medium-range forecasts

```yml
predicted:
  label: NWM Medium Range Deterministic
  sources:
    - uri: https://[omitted D-Store URL]/nwm/3.0
      interface: nwm medium range deterministic channel rt conus hourly
  variable: streamflow
```

_NOTE: To use the NWM Medium Range Deterministic v2.1 and later *hourly* data, use interface `nwm medium range deterministic channel rt conus hourly`. Use of `nwm medium range deterministic channel rt conus`, designed for NWM v1.2 and earlier data, will result in every third hour being evaluated (NWM forecasts were for every three hours with NWM v1.2 and earlier)._

#### Example declaration for NWM ensemble, medium-range forecasts using the legacy NWM Medium Range Ensemble

```yml
predicted:
  label: NWM Medium Range Ensemble
  sources:
    - uri: https://[omitted D-Store URL]/nwm/3.0
      interface: nwm medium range ensemble channel rt conus hourly
  variable: streamflow
```

_NOTE: To use the NWM Medium Range Deterministic v2.1 and later hourly data, use interface `nwm medium range ensemble channel rt conus hourly`. Use of `nwm medium range ensemble channel rt conus`, designed for NWM v1.2 and earlier data, will result in every third hour being evaluated (NWM forecasts were for every three hours with NWM v2.0 and earlier)._

#### Example for another variable from dstore, such as `qSfcLatRunoff`:

```yml
predicted:
  label: NWM Short Range
  sources:
    - uri: https://[omitted D-Store URL]/nwm/3.0
      interface: nwm short range channel rt conus
  variable: qSfcLatRunoff
```

#### Example combining the NWM medium-range ensemble forecasts for NWM v2.1 and v2.2 into a single evaluation:

```yml
predicted:
  label: NWM Medium Range Ensemble
  sources:
    - uri: https://[omitted D-Store URL]/nwm/3.0
      interface: nwm medium range deterministic channel rt conus hourly
    - uri: https://nwcal-dstore.nwc.nws.noaa.gov/nwm/2.1
      interface: nwm medium range deterministic channel rt conus hourly
  variable: streamflow
```

## Example use of nomads

Nomads has one or two days available, constantly changing date-range availability:

```yml
predicted:
  label: NWM Long Range Ensemble
  sources:
    - uri: https://nomads.ncep.noaa.gov/pub/data/nccf/com/nwm/prod/
      interface: nwm long range channel rt conus
  variable: streamflow
```

## Example use of Amazon S3

Amazon S3’s noaa-nwm-pds bucket has around 30 days available, constantly changing availability:

```yml
predicted:
  label: NWM Short Range
  sources:
    - uri: https://s3.amazonaws.com/noaa-nwm-pds/
      interface: nwm short range channel rt conus
  variable: streamflow
```