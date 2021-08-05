## UPP Release Page

All [releases](https://github.com/NOAA-EMC/EMC_post/releases) available on GitHub.

***

## UPP v9.0.0 Community Release

**Tag** upp_v9.0.0

**Release Notes**

Notes on the release can be found on the [Release for UPP V9.0.0](https://github.com/NOAA-EMC/EMC_post/releases/tag/upp_v9.0.0) page.

**Known Issues**

* When using the community run script, scripts/run_upp, forecast hours 8 and 9 are not output correctly because of an issue with the formatting for the variable 'fhr' due to Bash shell standards. Users can applying the following fix to the run_upp script.
> 
Modify lines 276 and 277 to read:

fhr=\`printf "%02i" ${fhr#0}\`<br>
fhour=\`printf "%03i" ${fhr##0}\`