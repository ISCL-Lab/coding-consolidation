from pathlib import Path
from pathlib import PureWindowsPath
import subprocess
import split
import merge
import os
import posixpath
import json
# Input: a bunch of .xslx files...
# 1. Split each .xslx into a subfolder that contain .csvs for every sheet
# 2. If not every subfolder has the same # of files, throw error
# 3. Iterate through the subfolders for matching pairs of files, placing them as list of file paths in a larger sublist
        # EX: [[filepath1, filepath2, filepath 3], [filepath1, filepath2, filepath 3]]
# 4. For each element in that list, create a temp folder to copy those files into with the names that the r code looks for
# 5. Run rfile which should put output csvs into output folder
# 6. rename that recently created output with the name of the files before
# 6. Turn the csvs into a single xlsx again

INPUT_SOURCE = Path("src/Input")
OUTPUT_SOURCE = Path("src/Output")
CSV_SOURCE = INPUT_SOURCE / "csv"
SCRIPT_SOURCE = Path("src/consolidation.R")

# Structured in seperate functions to allow for sequential running i.e. modifying csv list before running r code and merging

DATA_FILE = Path("data.json")

def main():
    # if not DATA_FILE.is_file():
    #     with open("data.json", "w") as f:
    #         json.dump(split.splitExcel(INPUT_SOURCE, CSV_SOURCE), f)
    # with open("data.json", "r") as f:
    folders = split.splitExcel(INPUT_SOURCE, CSV_SOURCE)

    if not len(folders) == 5:
        print("Must have exactly 5 input .xslx files!")
        return

    file_lists = [sorted(os.listdir(folder))
                  for folder in folders]
    for files in zip(*file_lists):
        paths = [posixpath.join(PureWindowsPath(folder).as_posix(), filename)
                for folder, filename in zip(folders, files)]

        # print(os.path.basename(paths[0]))
        # for path in paths:
        #     print(path)
        
        subprocess.run(
            ["Rscript", SCRIPT_SOURCE.as_posix(), os.path.basename(paths[0]), *paths, OUTPUT_SOURCE],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            check=True)

    merge.mergeExcel(OUTPUT_SOURCE)





if __name__ == "__main__":
    main()