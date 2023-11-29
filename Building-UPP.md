## Build standalone UPP via cmake with develop branch
***
The UPP users can check out develop branch and build UPP executable or UPP lib on WCOSS-Dell, WCOSS-Cray, WCOSS2, Hera, Orion, Jet, and Cheyenne as:
```
> cd tests
> ./compile_upp.sh
```
The executable upp.x is under exec/ and upp lib file libupp.a and relevant include files are under tests/install/lib and tests/install/inlcude. 


## Prerequisite Libraries
Currently, all prerequisite libraries are built via [spack-stack](https://github.com/JCSDA/spack-stack) or [HPC-stack](https://github.com/NOAA-EMC/hpc-stack). The most updated list of modules can be viewed in the [modulefiles directory](https://github.com/NOAA-EMC/UPP/tree/develop/modulefiles). The [upp_common.lua](https://github.com/NOAA-EMC/UPP/blob/develop/modulefiles/upp_common.lua) modulefile contains modules used by all platforms that run UPP. Each machine's modulefile contains additional information on module versions specific to that platform. If building UPP on a platform not listed above and supported through the `compile_upp.sh` script, the user must first install hpc-stack or spack-stack and add the proper modulefiles to the UPP directory tree under `UPP/modulefiles`. Users on a non-Tier-1 system should look at the modulefile for the system whose architecture most closely resembles their own system’s architecture.

**NCEPLIBS**

Library name | source       | version
------------ | -------------|--------
bacio | https://github.com/NOAA-EMC/NCEPLIBS-bacio | 2.4.1 | 
SP | https://github.com/NOAA-EMC/NCEPLIBS-sp | 2.3.3 |
IP | https://github.com/NOAA-EMC/NCEPLIBS-ip | 4.3.0 |
w3emc | https://github.com/NOAA-EMC/NCEPLIBS-w3emc | 2.10.0 |
nemsio | https://github.com/NOAA-EMC/NCEPLIBS-nemsio | 2.5.4 |
g2 | https://github.com/NOAA-EMC/NCEPLIBS-g2 | 3.4.5 |
g2tmpl | https://github.com/NOAA-EMC/NCEPLIBS-g2tmpl | 1.10.2 |
wrfio | https://github.com/NOAA-EMC/NCEPLIBS-wrf_io | 1.2.0 |
sigio | https://github.com/NOAA-EMC/NCEPLIBS-sigio | 2.3.2 |
sfcio | https://github.com/NOAA-EMC/NCEPLIBS-sfcio | 1.4.1 |

**Third-Party Packages**

Library name | source       | version| 
------------ | -------------|--------
crtm | https://github.com/NOAA-EMC/EMC_crtm | 2.4.0
parallelio | https://github.com/NCAR/ParallelIO | 2.5.10 
netcdf-c | https://downloads.unidata.ucar.edu/netcdf/ | 4.9.2
netcdf-fortran | https://downloads.unidata.ucar.edu/netcdf/ | 4.6.0
HDF5-parallel | https://support.hdfgroup.org/downloads/index.html | 1.14.0
jasper | https://github.com/mdadams/jasper | 2.0.32
zlib | https://github.com/madler/zlib |1.2.13
libpng | http://www.libpng.org/pub/png/libpng.html | 1.6.37


***
## Build latest public UPP version via cmake
These procedures can be used to build the latest public release of UPP from scratch on non-NOAA platforms as well as NOAA platforms. 
Details on the installation can be found:
https://upp.readthedocs.io/en/latest/Installation.html

A list of pre-configured platforms, compiler versions, and NCEPLIBS install for upp_v9.0.0 can be found [here](https://github.com/ufs-community/ufs-srweather-app/wiki/Supported-Platforms-and-Compilers#support-level-1--pre-configured-platforms).