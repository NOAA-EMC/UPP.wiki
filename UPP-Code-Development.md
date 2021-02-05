# Code Mangers
* NCEP production suite implementation branches - **develop**, **master**, release/gefs(gfs)*:  
  Wen Meng(Wen.Meng@noaa.gov), Hui-ya Chuang(Hui-ya.Chuang@noaa.gov)
* DTC community branch - **DTC_post**:  
  Kate Fossell(fossell@ucar.edu)
* UFS release branch - **release/public-v***:  
  Kate Fossell(fossell@ucar.edu), Wen Meng(Wen.Meng@noaa.gov)
* HWRF implementation branch - **HWRF**:  
  Zhan Zhang(zhan.zhang@noaa.gov), Bin Liu(Bin.Liu@noaa.gov)


# Contribute changes in UPP main development branch develop
1. Make your UPP fork from https://github.com/NOAA-EMC/EMC_post  
  See [here](https://help.github.com/en/articles/fork-a-repo) for how to do it.
2. Under your UPP fork, create a feature branch off the branch "develop" at the original repos.  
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
5. Sync your feature branch with latest changes in branch develop at original repository.  
  See [here](https://github.com/NOAA-EMC/EMC_post/wiki/UPP-Code-Development#update-your-branch-at-your-fork-with-branch-develop-at-original-repository) for how to do
6. Run the UPP regression tests at least one UPP supported platform.  
   See [here](https://docs.google.com/document/d/1gtk1DBxEa9GsaWbxrxtB4Ot7U_lNIHjLXaU2F6FyD7M/edit) for how to run
7. Use pull request to submit the changes from your feature branch to the branch develop at original repository.  
  See [here](https://help.github.com/en/github/collaborating-with-issues-and-pull-requests/creating-a-pull-request-from-a-fork) for how do it.
8. Notify UPP code manager Wen Meng (wen.meng@noaa.gov) or Hui-ya Chuang (hui-ya.chuang@noaa.gov) for your pull request. They will run the UPP regression tests and merge your changes into the branch "develop" at original repository.
9. After your pull request is merged at original repository, delete your feature branch. You may repeat step 2) to 8) for your next development. 

# Update your branch at your fork with branch develop at original repository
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
  Please see [here](https://docs.google.com/document/d/1r2BQtAI33S_zCDh6Ko-aFW0kO79MYILspW31Bw4zE60/edit) for the user guide of adding a new variable in UPP
