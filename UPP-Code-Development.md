# Code Managers
* NCEP production suite implementation branches - **develop**, **master**, release/gefs(gfs)*:  
  Wen Meng(Wen.Meng@noaa.gov), Hui-ya Chuang(Hui-ya.Chuang@noaa.gov)
* UFS release branch - **release/public-v***:  
  Kate Fossell(fossell@ucar.edu), Wen Meng(Wen.Meng@noaa.gov)
* HWRF implementation branch - **HWRF**:  
  Zhan Zhang(zhan.zhang@noaa.gov), Bin Liu(Bin.Liu@noaa.gov)


# Contribute changes in UPP main development branch develop
1. Make your UPP fork from https://github.com/NOAA-EMC/EMC_post  
  See [here](https://help.github.com/en/articles/fork-a-repo) for how to do it.
2. Under your UPP fork, create a feature branch off the branch "develop" at the authoritative repos.  
  ```
  >git clone git@github.com:your_github_account/EMC_post.git 
  >git remote add upstream git@github.com:NOAA-EMC/EMC_post.git  
  >git remote -v
  >git fetch upstream
  >git checkout upstream/develop
  >git checkout -b your_feature_branch  
  >git push -u origin your_feature_branch  
  ```  

3. Add your changes in the feature branch and commit.
4. Open a new issue at https://github.com/NOAA-EMC/EMC_post/issues and briefly document your changes.
5. Sync your feature branch with latest changes in branch develop at authoritative repository.  
  See [here](https://github.com/NOAA-EMC/EMC_post/wiki/UPP-Code-Development#update-your-branch-at-your-fork-with-branch-develop-at-original-repository) for how to do
6. Run the UPP regression tests on one of UPP supported platforms (WCOSS-Dell, WCOSS-Cray, Hera).  
   See [here](https://docs.google.com/document/d/1gtk1DBxEa9GsaWbxrxtB4Ot7U_lNIHjLXaU2F6FyD7M/edit) for how to run
7. Use pull request to submit the changes from your feature branch to the branch develop at authoritative repository.  
  See [here](https://help.github.com/en/github/collaborating-with-issues-and-pull-requests/creating-a-pull-request-from-a-fork) for how do it.
8. Notify UPP code manager Wen Meng (wen.meng@noaa.gov) or Hui-ya Chuang (hui-ya.chuang@noaa.gov) for your pull request. They will run the UPP regression tests and merge your changes into the branch "develop" at original repository.
9. After your pull request is merged at authoritative repository, delete your feature branch. You may repeat step 2) to 8) for your next development. 

# Contribute changes in UPP for public UFS application branches
Changes may be proposed to any release/public* branch that is in active development. Bug fixes may also be proposed to branches already frozen and code managers will help determine the appropriate action. Developers should contact the branch code manager (see above) for questions and assistance.  

Procedures are similar to those for develop branch above, but with key changes to the name of the branch cloned, populating submodules, and additional tests to ensure platform portability.  

1. Make you fork the UPP repository from https://github.com/NOAA-EMC/EMC_post  
  See [here](https://help.github.com/en/articles/fork-a-repo) for how to do it.
2. Under your UPP fork, create a feature branch off the branch "develop" at the original repos.  
  ```
  >git clone -b _branch_name_ --recurse-submodules git@github.com:your_github_account/EMC_post.git  
  (** can replace git@ with https:// if ssh keys not set up)
  >git remote add upstream git@github.com:NOAA-EMC/EMC_post.git  
  >git remote -v
  >git fetch upstream
  >git checkout upstream/_branch_name_
  >git checkout -b _your_feature_branch_  
  >git push -u origin _your_feature_branch_  
  ```  

3. Add your changes in the feature branch and commit.
4. Open a new issue at https://github.com/NOAA-EMC/EMC_post/issues and briefly document your changes.  Please add tags to reflect the nature of the issue and branch it affects. 
5. Sync your feature branch with latest changes in the corresponding branch at upstream EMC_post repository (if needed).  
  See [here](https://github.com/NOAA-EMC/EMC_post/wiki/UPP-Code-Development#update-your-branch-at-your-fork-with-branch-develop-at-original-repository) for how to do
6. Run the UPP regression tests at least one UPP supported NOAA platform. 
  See [here](https://docs.google.com/document/d/1gtk1DBxEa9GsaWbxrxtB4Ot7U_lNIHjLXaU2F6FyD7M/edit) for how to run. If you do not have access to a NOAA HPC, please contact branch code manager. <br>

7. If you have access to NOAA’s Hera or NCAR’s Cheyenne, developers have the option to use the [DTC regression testing framework](https://github.com/NCAR/UFFDA) for additional testing, this may be requested by code managers as well. This is currently only available for changes proposed to develop branch or any new release/public* branches to come (none yet as of April 2021). Contact branch code manager for questions.  

8. Use pull request to submit the changes from your feature branch to the branch develop at original repository.  
  See [here](https://help.github.com/en/github/collaborating-with-issues-and-pull-requests/creating-a-pull-request-from-a-fork) for how do it.
9. Add the branch code manager (see list above) as a Reviewer on your PR.  This will notify UPP code manager for your pull request. They will run the UPP regression tests and merge your changes into the branch at original EMC_Post repository.
10. After your pull request is merged at original repository, delete your feature branch. You may repeat step 2) to 8) for your next development. 

Typically, changes incorporated directly into the release/public* branches will be merged into the develop branch by code managers after the public release. Should a change be considered an essential bug fix needed in develop branch as well, code managers will work with the developer to facilitate that process.

# Update your branch at your fork with branch develop at authoritative repository
* Clone your UPP fork
 ```
  >git clone git@github.com:your_github_account/EMC_post.git
 ```
* checkout your feature branch   
 ```
  >git checkout your_branch
 ```
* Add upstream and sync  
 ```
  >git remote add upstream git@github.com:NOAA-EMC/EMC_post.git   
  >git fetch upstream  
  >git merge upstream/develop  
  >git push origin  
  ```
# Add a new variable in UPP
  Please see [here](https://docs.google.com/document/d/1r2BQtAI33S_zCDh6Ko-aFW0kO79MYILspW31Bw4zE60/edit) for the user guide of adding a new variable in UPP.

An example of this procedure can be found in the public Users Guide at https://upp.readthedocs.io/en/latest/AddNewVariable.html.<br>
Requests for help with adding new variables can posted on the UPP section of the UFS Forum: https://forums.ufscommunity.org/forum/post-processing
