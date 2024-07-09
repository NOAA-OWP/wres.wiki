UNDER CONSTRUCTION!

PUTTING THIS HERE SO I DON'T LOST WHAT I DID:




## 3.5 What file formats can be read by the WRES?

In general, evaluation input data can be either 

1. requested from a web-service, or 
1. available on the local files system with the WRES having read permissions.  

The following web services may be accessible options for obtaining input data:

- **USGS Observations**:  The WRES can pull observations directly from the USGS National Water Information System (NWIS) where such observations are available.  Instructions for configuration are provided via Example 5 within [[Complete Examples of Evaluation Declarations]]. Not only is WRES not responsible for the accuracy of data, but also not responsible for availability of data services nor data availability within those services. One may subscribe to NWIS service announcements at https://listserv.usgs.gov/mailman/listinfo/nwisweb-notification
- **Recent NWM data via WRDS Services**: If you have access to WRDS services (see note, below), the WRES can read recent (generally, 90 days) NWM data directly from services developed by the OWP WRDS team. 
- **AHPS Forecasts via WRDS API**: If you have access to WRDS services (see note, below), a decades long archive of AHPS forecast data is available to support a WRES evaluation.

_NOTE: WRDS services are only accessible from within the NWC network. If you are on that network OR you are using the Central OWP WRES, then you should have access to those services; see the NOAA VLab project WRES User Support wiki for information on how to declare use of WRDS services._

Files provided to the WRES must be in one of the following formats:
   
- **WRES-Compliant CSV Files**: The files must follow a specific format, described at [[Format Requirements for CSV Files]].
- **CHPS/FEWS PI-timeseries XML files**:  The files can be gzipped (i.e., *.xml.gz) or tarred and gzipped (see compressed archives, below).  However, they may not be gzipped XML files that are then tarred (i.e., a .tar containing .xml.gz is not allowed).
- **Fast-Infoset encoded CHPS/FEWS PI-timeseries XML files**: The files can be gzipped (i.e., *.fi.gz) or tarred and gzipped (see compressed archives, below). However, they may not be gzipped files that are then tarred (i.e., a .tar containing .fi.gz is not allowed).
- **NWS datacard format files**:  This format is allowed for observed or simulation data only.  *It is highly recommended that this format be avoided if possible.* It insufficiently describes the data contained, therefore requiring specification of declaration that other formats do not.
- **WRDS-JSON Format Files**: WRDS services will use a JSON format for data interchange.  The WRES can also read data formatted following WRDS-JSON from flat files. 
- **NWM v1.1 - v3.0 compliant netCDF files**:  To be considered NWM-compliant, the NetCDF must include the expected metadata. For more information, see [[Format Requirements for NetCDF Files]].
- **NWM data available on-line**: In general, the WRES can read NWM netCDF files from any online location so long as (1) WRES has access and (2) the files are organized identically to what is found in the NOMADS; again, see [[Configuring the Raw NWM Data Source]].  For example, it can access data provided through the @para.nomads.ncep.noaa.gov@ website: https://para.nomads.ncep.noaa.gov/pub/data/nccf/com/nwm/para/.  _NOTE: If you have access to NWC resources, then you can obtain NWM data from the NWC D-Store; see the NOAA VLab WRES User Support project wiki for more information)._
- **USGS JSON (WaterML)**: The WRES can read files in USGS-style, JSON, WaterML format.  WaterML is described "here":https://www.ogc.org/standards/waterml. 

The following compressed archives of files can be read:

- **Tarred/Gzipped Archives**: The WRES can read archives of tarred/gzipped (e.g., .tgz or .tar.gz) files following any of the formats mentioned above with the exception of raw NWM data.
- **Gzipped Data**: The WRES can read gzipped (e.g., .gz) files following any of the formats mentioned above with the exception of raw NWM data.
