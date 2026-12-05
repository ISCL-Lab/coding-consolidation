from pathlib import Path
import pandas as pd

def mergeExcel(output_path):
    df = pd.concat([pd.read_csv(f) for f in output_path.glob("*.csv")], ignore_index=True)
    df.to_excel("merged.xlsx", index=False)
