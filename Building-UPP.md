## Build standalone UPP via cmake with develop branch
***
The UPP users can check out develop branch and build UPP executable or UPP lib on WCOSS-Dell, WCOSS-Cray, WCOSS2, Hera, Orion, Jet, and Cheyenne as:
```
> cd tests
> ./compile_upp.sh
```
The executable upp.x is under exec/ and upp lib file libupp.a and relevant include files are under tests/install/lib and tests/install/inlcude. 


## Prerequisite libraries
Currently all prerequisite libraries are built via [HPC-stack](https://github.com/NOAA-EMC/hpc-stack). If building UPP on a platform not listed above and supported through the compile_upp.sh script, the user but first install hpc-stack and add the proper module files to the UPP directory tree.  
* **NCEPLIBS**

Library name | source       | version
------------ | -------------|--------
bacio | https://github.com/NOAA-EMC/NCEPLIBS-bacio | 2.4.1 | 
SP | https://github.com/NOAA-EMC/NCEPLIBS-sp | 2.3.3 |
IP | https://github.com/NOAA-EMC/NCEPLIBS-ip | 3.3.3 |
w3emc | https://github.com/NOAA-EMC/NCEPLIBS-w3emc | 2.9.2 |
nemsio | https://github.com/NOAA-EMC/NCEPLIBS-nemsio | 2.5.2 |
g2 | https://github.com/NOAA-EMC/NCEPLIBS-g2 | 3.4.5 |
g2tmpl | https://github.com/NOAA-EMC/NCEPLIBS-g2tmpl | 1.10.2 |
wrfio | https://github.com/NOAA-EMC/NCEPLIBS-wrf_io | 1.2.0 |
sigio | https://github.com/NOAA-EMC/NCEPLIBS-sigio | 2.3.2 |

* **The Third Party**

Library name | source       | version| 
------------ | -------------|--------
crtm | https://github.com/NOAA-EMC/EMC_crtm | 2.4.0
NetCDF-parallel | https://www.unidata.ucar.edu/downloads/netcdf/index.jsp | 4.7.4
HDF5-parallel |  | 1.10.6
jasper | https://github.com/mdadams/jasper | 2.0.25
zlib | https://github.com/madler/zlib |1.2.11
libpng | http://www.libpng.org/pub/png/libpng.html | 1.6.37

***
## Build latest public UPP version via cmake
These procedures can be used to build the latest public release of UPP from scratch on non-NOAA platforms as well as NOAA platforms. 
Details on the installation can be found:
https://upp.readthedocs.io/en/latest/Installation.html

A list of pre-configured platforms, compiler versions, and NCEPLIBS install for upp_v9.0.0 can be found [here](https://github.com/ufs-community/ufs-srweather-app/wiki/Supported-Platforms-and-Compilers#support-level-1--pre-configured-platforms).