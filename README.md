## How to Use the Emu Processing Script

This Bash script automates running **Emu** on multiple FASTQ files and generates combined abundance tables for downstream analysis.

### Prerequisites
- Install [Conda or Mamba](https://docs.conda.io/en/latest/miniconda.html) and create/activate the environment with Emu installed.
- Download or build the **Emu database** you want to use.
- Ensure `minimap2` is installed (recommended version ≥ 2.22).

### Setup
1. Place all your FASTQ files in a folder called `fastqs` inside the same directory as the script (or adjust the `DIR` variable in the script to point to your FASTQ folder).  
2. Update the following paths in the script to match your system:
   - `EMU_DB_DIR` → path to your Emu database folder
   - Conda/Mamba environment activation lines → path to your Conda/Mamba install and environment name
3. Make the script executable and then run the code:
```bash
chmod +x run_emu.sh

./run_emu.sh
```

### The script will process all FASTQ files in the specified folder.
Output files (relative abundances, read assignments, combined tables) will be saved in the emu_output folder.
Species-level, genus-level, and phylum-level combined tables will be generated automatically.

### Notes -
The script uses multiple threads (adjust --threads in the script as needed).
It keeps intermediate files and read assignment files (--keep-counts and --keep-read-assignments) for detailed analysis.
Execution time depends on the number of samples and their size. Logs will show start and end times for each sample.
