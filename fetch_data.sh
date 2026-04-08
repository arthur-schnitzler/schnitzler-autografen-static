#!/bin/bash

echo "fetching transkriptions from data_repo"
rm -rf data/
curl -LO https://github.com/arthur-schnitzler/schnitzler-autografen-data/archive/refs/heads/main.zip
unzip main.zip

mv ./schnitzler-autografen-data-main/data/ .

rm main.zip
rm -rf ./schnitzler-autografen-data-main

# echo "fetch imprint"
# ./shellscripts/dl_imprint.sh
