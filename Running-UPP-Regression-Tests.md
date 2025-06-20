## Running the Full Regression Test (RT) Suite Before a Pull Request

To run the full regression test (RT) suite in preparation for opening a pull request (PR):

1. **Navigate to your local UPP fork containing the changes**, and run the included RT script from the `/ci` directory:

   ```bash
   cd /path/to/UPP/ci
   nohup ./rt.sh -a <my_account> -r $PWD/rundir -t $PWD/../ &
   ```

   Replace `<my_account>` with the name of your account that has permissions to run jobs.

   The terminal will display a message like:

   ```
   nohup: ignoring input and appending output to ‘nohup.out’
   ```

   You may continue using the terminal while the RTs run in the background.

---

### Test Duration

The time required to run the tests depends on the job queue. On faster systems, it may take around 30 minutes. On machines with longer wait times, it can take several hours.

---

## Reviewing Results

- Check `rt.log.<machine>/nohup.out` for a summary of any changes in results.
- The tests are complete when:
  - There are 16 timestamps, and
  - You see a message like:
    ```
    No changes in test results detected.
    ```

- The `/work` directory (within `UPP/ci`) will contain `out.post.<test_name>` files with output and runtime errors.
- The `/rundir` directory will contain:
  - Test case results
  - `.diff` files showing any changes compared to baseline results

**Tip:** Review the `.diff` files to confirm changes are expected.

**Known Issue:** Changes in the `rap_pe_test` case for field 708 Convective Cloud Layer may be ignored. This is a known issue and will always appear in `WRFPRS.diff`.

---

## Additional Configuration

For repeated or customized regression test runs:

- Edit the `rt.sh` file to set specific test cases or the build step to `"no"` if you want to skip them.
- Before submitting a PR, re-enable all test cases and build settings and perform a full RT run. This ensures Code Managers (CMs) can verify your results.

### `rt.sh` Options

- `-w` — specify the work directory for test case job output  
- `-r` — specify the run directory for baselines and `.diff` comparison

**Note:** Legacy options `-b`, `-u`, `-c`, and `-t` are deprecated and can be ignored.
