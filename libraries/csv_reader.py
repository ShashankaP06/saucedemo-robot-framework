"""Custom Robot Framework library to read CSV test data for data-driven tests."""
import csv
from pathlib import Path
from typing import List, Dict, Any


class CsvReader:
    """Robot Framework library for reading CSV files as test data."""

    ROBOT_LIBRARY_SCOPE = "GLOBAL"
    ROBOT_LIBRARY_VERSION = "1.0.0"

    def read_csv_as_list(self, file_path: str, encoding: str = "utf-8") -> List[List[str]]:
        """
        Read CSV file and return rows as list of lists (excluding header).
        """
        path = Path(file_path)
        if not path.is_absolute():
            path = Path(__file__).resolve().parent.parent / "data" / path.name
        if not path.exists():
            raise FileNotFoundError(f"CSV file not found: {path}")
        rows = []
        with open(path, newline="", encoding=encoding) as f:
            reader = csv.reader(f)
            header = next(reader, None)
            for row in reader:
                if row:
                    rows.append(row)
        return rows

    def read_csv_as_dicts(self, file_path: str, encoding: str = "utf-8") -> List[Dict[str, str]]:
        """
        Read CSV file and return list of dicts (header = keys).
        """
        path = Path(file_path)
        if not path.is_absolute():
            path = Path(__file__).resolve().parent.parent / "data" / path.name
        if not path.exists():
            raise FileNotFoundError(f"CSV file not found: {path}")
        with open(path, newline="", encoding=encoding) as f:
            reader = csv.DictReader(f)
            return list(reader)

    def get_login_data(self, file_path: str = "login_data.csv") -> List[Dict[str, str]]:
        """Convenience method: returns login data rows as list of dicts."""
        return self.read_csv_as_dicts(file_path)

    def get_checkout_data(self, file_path: str = "checkout_data.csv") -> List[Dict[str, str]]:
        """Convenience method: returns checkout data rows as list of dicts."""
        return self.read_csv_as_dicts(file_path)
