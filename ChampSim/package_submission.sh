#!/bin/bash

# REPLACE 'X' WITH YOUR ACTUAL PROJECT NUMBER!
PROJECT_NO="X"
DIR_NAME="GroupNo_49_ProjectNo_${PROJECT_NO}"
ZIP_NAME="${DIR_NAME}.zip"

echo "Creating submission directory: $DIR_NAME..."
mkdir -p $DIR_NAME

# 1. Core Deliverables (Report, PPT, README, CSV)
cp CA_Project_Report.pdf CA_Project_PPT.pdf endsem_evaluation_metrics.csv README.md $DIR_NAME/ 2>/dev/null

# 2. Python Scripts & Plots
cp parse_endsem_metrics.py plot_*.py $DIR_NAME/
cp -r plots $DIR_NAME/

# 3. Configuration Files & Run Scripts
cp *_config.json run_*.sh config.sh $DIR_NAME/

# 4. Modified Source Code (Prefetchers)
mkdir -p $DIR_NAME/source_code/improved_stride
cp prefetcher/improved_stride/* $DIR_NAME/source_code/improved_stride/
cp prefetcher/spp_dev/spp_dev.cc $DIR_NAME/source_code/spp_dev_patched.cc

# 5. One Representative Log File
mkdir -p $DIR_NAME/sample_log
# Grabbing just one small log file from the baseline results
find results_baseline -name "*.txt" | head -n 1 | xargs -I {} cp {} $DIR_NAME/sample_log/

# 6. Zip the directory (excluding any hidden OS files)
echo "Zipping files into $ZIP_NAME..."
zip -r $ZIP_NAME $DIR_NAME -x "*.DS_Store"

# 7. Clean up the temporary folder
rm -rf $DIR_NAME

echo "Success! Your submission file $ZIP_NAME is ready."
echo "Please verify its contents using: unzip -l $ZIP_NAME"
