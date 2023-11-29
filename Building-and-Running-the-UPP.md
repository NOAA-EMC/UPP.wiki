## Building the UPP

### Build standalone UPP via cmake with develop branch
***
The UPP users can check out develop branch and build UPP executable or UPP lib on WCOSS-Dell, WCOSS-Cray, WCOSS2, Hera, Orion, Jet, and Cheyenne as:
```
> cd tests
> ./compile_upp.sh
```
The executable upp.x is under exec/ and upp lib file libupp.a and relevant include files are under tests/install/lib and tests/install/inlcude. 

***
### Build latest public UPP version via cmake
These procedures can be used to build the latest public release of UPP from scratch on non-NOAA platforms as well as NOAA platforms. 
Details on the installation can be found:
https://upp.readthedocs.io/en/latest/Installation.html

A list of pre-configured platforms, compiler versions, and NCEPLIBS install for upp_v9.0.0 can be found [here](https://github.com/ufs-community/ufs-srweather-app/wiki/Supported-Platforms-and-Compilers#support-level-1--pre-configured-platforms).

## How to Run the UPP
Step by step guides to running standalone UPP (not part of an application) can be found in the latest [UPP Users Guide](https://upp.readthedocs.io/en/latest/).  When running as part of an application, e.g. UFS SRW or MRW Apps, operational workflows, etc., please refer to application documentation for running UPP as part of that system. 

## itag templates
Below are a few examples of itags used for running different applications. Please see [UPP Users Guide](https://upp.readthedocs.io/en/latest/) for more information about itags.

* itag for processing RRFS 
```
&model_inputs
fileName='/u/Wen.Meng/noscrubd/ncep_post/post_regression_test_new/data_in/dynf006.nc'
IOFORM='netcdf'
grib='grib2'
DateStr='2019-06-20_06:00:00'
MODELNAME='FV3R'
fileNameFlux='/u/Wen.Meng/noscrubd/ncep_post/post_regression_test_new/data_in/phyf006.nc'
/
&NAMPGB
KPO=47,PO=1000.,975.,950.,925.,900.,875.,850.,825.,800.,775.,750.,725.,700.,675.,650.,625.,600.,575.,550.,525.,500.,475.,450.,425.,400.,375.,350.,325.,300.,275.,250.,225.,200.,175.,150.,125.,100.,70.,50.,30.,20.,10.,7.,5.,3.,2.,1.,
/
```
* itag for processing HAFS
```
&model_inputs
fileName='/u/Wen.Meng/noscrubd/ncep_post/post_regression_test_new/data_in/dynf009.nc'
IOFORM='netcdf'
grib='grib2'
DateStr='2020-08-25_21:00:00'
MODELNAME='FV3R'
fileNameFlux='/u/Wen.Meng/noscrubd/ncep_post/post_regression_test_new/data_in/phyf009.nc'
/
&NAMPGB
KPO=47,PO=1000.,975.,950.,925.,900.,875.,850.,825.,800.,775.,750.,725.,700.,675.,650.,625.,600.,575.,550.,525.,500.,475.,450.,425.,400.,375.,350.,325.,300.,275.,250.,225.,200.,175.,150.,125.,100.,70.,50.,30.,20.,10.,7.,5.,3.,2.,1.,
/
```
* itag for processing 3DRTMA
```
&model_inputs
fileName='/u/Wen.Meng/noscrubd/ncep_post/post_regression_test_new/data_in/3drtma/rtma3d.t0000z.wrf_inout.nc'
IOFORM='netcdf'
grib='grib2'
DateStr='2020-11-30_00:00:00'
MODELNAME='RAPR'
SUBMODELNAME='RTMA'
/
&NAMPGB
KPO=47,PO=2.,5.,7.,10.,20.,30.,50.,70.,75.,100.,125.,150.,175.,200.,225.,250.,275.,300.,325.,350.,375.,400.,425.,450.,475.,500.,525.,550.,575.,600.,625.,650.,675.,700.,725.,750.,775.,800.,825.,850.,875.,900.,925.,950.,975.,1000.,1013.2
/
```
* itag for processing GFS/GEFS
```
&model_inputs
fileName='nemsfile'
IOFORM='netcdfpara'
grib='grib2'
DateStr='2021-02-16_06:00:00'
MODELNAME='GFS'
fileNameFlux='flxfile'
/
&NAMPGB
KPO=57,PO=1000.,975.,950.,925.,900.,875.,850.,825.,800.,775.,750.,725.,700.,675.,650.,625.,600.,575.,550.,525.,500.,475.,450.,425.,400.,375.,350.,325.,300.,275.,250.,225.,200.,175.,150.,125.,100.,70.,50.,40.,30.,20.,15.,10.,7.,5.,3.,2.,1.,0.7,0.4,0.2,0.1,0.07,0.04,0.02,0.01,
/
```