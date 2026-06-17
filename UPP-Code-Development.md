# On This Page

* [Code Managers](#code-managers)
* [Contributing Changes to UPP `develop`](#contribute-changes-to-the-upp-main-development-branch-develop)
* [Contributing Changes to Other UPP Branches](#contribute-changes-to-other-upp-branches)
* [Adding a New Variable in UPP](#adding-a-new-variable-in-upp)
* [Testing Your Changes](#testing-your-changes)
* [Documenting Your Code](#documenting-your-code)
* [Troubleshooting](#troubleshooting)

# Code Managers
* NCEP production suite implementation branches - **develop**, **master**, release/gefs(gfs)*:  
  Wen Meng (Wen.Meng@noaa.gov), Benjamin Blake, (benjamin.blake@noaa.gov), Christopher Hill (christopher.m.hill@noaa.gov)
* UFS release branch - **release/public-v***:  
  Gillian Petro (gillian.petro@noaa.gov), Wen Meng(Wen.Meng@noaa.gov)
* HWRF implementation branch - **HWRF**:  
  Zhan Zhang (zhan.zhang@noaa.gov), Bin Liu (Bin.Liu@noaa.gov)


# Contribute Changes to the UPP Main Development Branch (`develop`)
1. Open a new issue at https://github.com/NOAA-EMC/UPP/issues and briefly document the changes you plan to contribute to UPP code and why they are needed.
1. Create a UPP fork from https://github.com/NOAA-EMC/UPP by following the GitHub documentation on how to [fork a repository](https://docs.github.com/en/get-started/quickstart/fork-a-repo#forking-a-repository). 
1. Clone your new UPP fork onto your local system and add the authoritative UPP repository as `upstream`.  
   ```
   >git clone git@github.com:your_github_account/UPP.git 
   >git remote add upstream git@github.com:NOAA-EMC/UPP.git  
   ```  

1. Under your UPP fork, create a feature branch off the `upstream/develop` branch. 
   ```
   >git fetch upstream
   >git checkout upstream/develop
   >git checkout -b your_feature_branch  
   >git push -u origin your_feature_branch  
   ```  
1. Add your changes to the feature branch, commit, and push the changes to your remote repository.
   - See the [Doxygen Documentation slides](https://github.com/NOAA-EMC/UPP/wiki/DoxygenDocumentation.pdf) for information on documenting any new variables added to the code. 
1. Sync your feature branch with latest changes in the authoritative repository's `develop` branch. 
   * _**On GitHub:**_ [Sync your feature branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/syncing-a-fork#syncing-a-fork-branch-from-the-web-ui) using the "Sync fork" button in the web UI. 
   * _**On the command line:**_ Run `git pull upstream develop` to introduce the latest changes from the `develop` branch. If there are conflicts, see GitHub's documentation on [resolving a merge conflict](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/addressing-merge-conflicts/resolving-a-merge-conflict-using-the-command-line). Users will need to visit files where there are conflicts and select which changes to keep or discard. For example, users might run:

      ```
      > cd my_UPP_clone
      > git remote add upstream git@github.com:NOAA-EMC/UPP.git
      > git fetch upstream
      > git merge upstream/develop
        **manually solve conflicts
      > git submodule update --init --recursive
        **use `git add` and `git commit` commands to save changes
      > git push -u origin my_branch
      ```
1. [Run the UPP regression tests](https://upp.readthedocs.io/en/develop/BuildingRunningTesting/TestingUPP.html) on one of the UPP's supported platforms (i.e., WCOSS2, Hera, Orion, Hercules).  
1. [Create a pull request](https://help.github.com/en/github/collaborating-with-issues-and-pull-requests/creating-a-pull-request-from-a-fork) to submit the changes from your feature branch to the `develop` branch of the UPP authoritative repository. 
1. Notify UPP code manager **Wen Meng** (wen.meng@noaa.gov) or **Benjamin Blake** (benjamin.blake@noaa.gov) for your pull request. They will run the UPP regression tests and merge your changes into the `develop` branch of the original authoritative repository.
1. After your pull request is merged into the authoritative repository, delete your feature branch. You may repeat steps 4-10 to add additional UPP developments. 

# Contribute Changes to Other UPP Branches
Changes may be proposed to any `release/public*` branch that is in active development. Bug fixes may also be proposed to branches already frozen, and code managers will help determine the appropriate action. Developers should contact the branch code manager (see above) for questions and assistance.  

Procedures are similar to those for the `develop` branch above but include key changes to the name of the branch cloned and tests required to ensure platform portability.  

1. Open a new issue at https://github.com/NOAA-EMC/UPP/issues and briefly document the changes you plan to contribute to UPP code and why they are needed.
1. Create a UPP fork from https://github.com/NOAA-EMC/UPP by following the GitHub documentation on how to [fork a repository](https://docs.github.com/en/get-started/quickstart/fork-a-repo#forking-a-repository). 
1. Clone your new UPP fork onto your local system and add the authoritative UPP repository as `upstream`.  
   ```
   >git clone git@github.com:your_github_account/UPP.git 
   >git remote add upstream git@github.com:NOAA-EMC/UPP.git  
   ```  

1. Under your UPP fork, create a feature branch off the branch you plan to work with (e.g., `release/public-v3`, `release/upp_v11.0.0`). This example will use `release/public-v3`.
   ```
   >git checkout release/public-v3
   >git checkout -b your_feature_branch  
   >git push -u origin your_feature_branch  
   ```  
1. Add your changes to the feature branch, commit, and push the changes to your remote repository.
   - See the [Doxygen Documentation slides](https://github.com/NOAA-EMC/UPP/wiki/DoxygenDocumentation.pdf) for information on documenting any new variables added to the code. 
1. Sync your feature branch with latest changes in the authoritative repository's corresponding branch (e.g., `release/public-v3`). 
   * _**On GitHub:**_ [Sync your feature branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/syncing-a-fork#syncing-a-fork-branch-from-the-web-ui) using the "Sync fork" button in the web UI. 
   * _**On the command line:**_ Run `git pull upstream branchname` (where `branchname` is replaced with the name of your branch) to introduce the latest changes from the desired UPP branch. If there are conflicts, see GitHub's documentation on [resolving a merge conflict](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/addressing-merge-conflicts/resolving-a-merge-conflict-using-the-command-line). Users will need to visit files where there are conflicts and select which changes to keep or discard. For example, users might run:

      ```
      > cd my_UPP_clone
      > git remote add upstream git@github.com:NOAA-EMC/UPP.git
      > git fetch upstream
      > git merge upstream/release/public-v3
        **manually solve conflicts
      > git submodule update --init --recursive
        **use `git add` and `git commit` commands to save desired changes
      > git push -u origin my_branch
      ```

1. [Create a pull request](https://help.github.com/en/github/collaborating-with-issues-and-pull-requests/creating-a-pull-request-from-a-fork) to submit the changes from your feature branch to the relevant branch of the UPP authoritative repository. 
1. Add the branch code manager (see [list above](#code-managers)) as a Reviewer on your PR.  This will notify the UPP code manager of your pull request. They will run the UPP regression tests and merge your changes into the branch in the authoritative UPP repository.
1. After your pull request is merged into the original repository, delete your feature branch. You may repeat steps 4-9 for any future development. 

Typically, changes incorporated directly into the `release/public*` branches will be merged into the `develop` branch by code managers after the public release. If a change is considered an essential bug fix needed in the `develop` branch as well, code managers will work with the developer to facilitate that process.

# Adding a New Variable in UPP
Please see the UPP User's Guide chapter on [Adding a New Variable](https://upp.readthedocs.io/en/develop/CustomizingTheUPP/AddNewVariable.html) for instructions.
Requests for help with adding new variables can be posted on the [UPP GitHub Discussions forum](https://github.com/NOAA-EMC/UPP/discussions/categories/q-a) in the Q&A section. 

Note that on Ursa, the usual process for generating a new/updated `postxconfig*.txt` file is slightly different due to a missing XML module (see [Issue #1250](https://github.com/NOAA-EMC/UPP/issues/1250)). The following workaround has been developed: 
```
wget https://raw.githubusercontent.com/wiki/NOAA-EMC/UPP/perl_venv_create.sh
chmod 755 perl_venv_create.sh
./perl_venv_create.sh perl_venv
source perl_venv/bin/activate
cpanm XML::LibXML
cd /path/to/UPP
cd parm
```
From here, users can use the same commands that are listed in the [documentation](https://upp.readthedocs.io/en/develop/BuildingRunningTesting/InputsOutputs.html#creating-the-flat-text-file), e.g.:
```
xmllint --noout --schema EMC_POST_CTRL_Schema.xsd your_user_defined_xml
/usr/bin/perl PostXMLPreprocessor.pl your_user_defined_xml post_avblflds.xml your_user_defined_flat
```

# Testing Your Changes

Unit tests help verify that individual UPP routines behave as expected and continue to produce correct results as the code evolves. They are an important safeguard against regressions, especially when existing routines are modified without an intended change in output. New code should be written so that it can be fully tested with the expectation that the test achieves 100% line coverage and branch coverage for the routine being tested. A good unit test has full coverage of every condition it calls, is reliable and self contained, fully covers all failure messages and is written for the intent of testing with detailed code purposes being commented in. 


The fully detailed documentation for more on unit testing (updating a test, adding to UPP, running in CI and more) can be found in the [Unit Tests](https://upp.readthedocs.io/en/develop/BuildingRunningTesting/UnitTests.html) section of the User Guide. 


To run the full regression test (RT) suite in preparation for opening a pull request (PR):

1. Navigate to the local clone of your UPP fork containing the changes you would like to introduce, and run the included RT script within `/ci`:

   ```bash
   cd /path/to/UPP/ci
   nohup ./rt.sh -a <my_account> -r $PWD/rundir -t $PWD/../ &
   ```

   where `my_account` is the name of an account where you have permissions to run jobs. The terminal will print a message like:

   ```
   nohup: ignoring input and appending output to ‘nohup.out’
   ```

   The user can continue to issue commands in the Terminal while the RTs run in the background.

> **Note**  
> The time it takes for tests to run is queue-dependent. RTs can take as little as half an hour to run, but on machines with long queue times, it can take several hours to complete the full set of tests.

1. Check `rt.log.<machine>/nohup.out` for a short summary of any changes in results. The tests are finished when there are 16 timestamps and a final results summary (e.g., “No changes in test results detected.”).

- The `/work` directory generated in `UPP/ci` contains `out.post.<test_name>` files, which list output from each test, including any unexpected errors during runtime.
- The `/rundir` directory generated within `UPP/ci` will include test case results, and `.diff` files located within each test’s directory will outline changes in fields with the current baselines.
- Confirm expected changes within the run directory `.diff` files if any are present.
  - Changes in the `rap_pe_test` case only consisting of field 708 Convective Cloud Layer may be ignored; this is a known bug and will always be present within the `WRFPRS.diff` file.

---

## Additional Configuration

For repeated regression test runs, users can edit the `rt.sh` file and disable the specified test cases by changing their respective values to `no.` Users can disable the build step as well with the same value for the build variable above the tests. Be sure to enable all test cases and build settings and conduct a full RT run in preparation for a pull request so that code managers (CMs) can confirm all changes in results are expected and consistent with the developer’s results.

`rt.sh` supports additional configuration of the regression tests using the following options:

- `w` — specify the work directory for test case job output  
- `r` — specify the run directory containing baselines and `.diff` files for result comparison

The following are legacy options and may be ignored by developers: `-b`, `-u`, `-c`, `-t`.


**Attention:**
NWS has a strict timeline on operational product delivery. Therefore, UPP code managers request developers
perform timing and memory usages tests.  If your updates outstandingly increase run time or significantly impact memory usage, they may not be approved by UPP code managers.

# Documenting Your Code
The UPP uses Doxygen to build [scientific documentation](https://noaa-emc.github.io/UPP/) for the code base. Developers are expected to include a Doxygen-styled comment line for any new variables they add to a file. See the [Doxygen Documentation slides](https://github.com/NOAA-EMC/UPP/wiki/DoxygenDocumentation.pdf) for information on documenting any new variables added to the code. **NOTE:** _**Developers are only responsible for the variables they add to the code**_ and do not need to provide documentation for already-existing but undocumented variables added by others. Fully documenting the UPP is a work in progress, and contributions to this end are welcome but not required. 

# Troubleshooting
View the following list of [NetCDF error codes](https://docs.unidata.ucar.edu/netcdf-c/current/nc-error-codes.html) as a starting point when trying to troubleshoot nondescript error messages. 
