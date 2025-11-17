#!/usr/bin/env python3

import re
import sys
from datetime import datetime

# ANSI color codes
YELLOW = '\033[93m'
GREEN = '\033[92m'
RED = '\033[91m'
RESET = '\033[0m'

def format_date(date_str):
    try:
        dt = datetime.strptime(date_str, "%Y-%m-%dT%H:%M:%S%z")
        return dt.strftime("%Y-%m-%d %H:%M:%S")
    except Exception:
        return date_str

def colorize_full_line(line):
    line = line.rstrip()
    if "pacman -" in line:
        return f"{YELLOW}{line}{RESET}"
    elif "installed" in line:
        return f"{GREEN}{line}{RESET}"
    elif "removed" in line:
        return f"{RED}{line}{RESET}"
    return line

def replace_date(line):
    match = re.match(r"\[([^\]]+)\]", line)
    if match:
        original_date = match.group(1)
        formatted_date = format_date(original_date)
        return line.replace(original_date, formatted_date, 1)
    return line

def process_log(file_path="/var/log/pacman.log"):
    try:
        with open(file_path, 'r') as f:
            lines = f.readlines()
    except FileNotFoundError:
        print(f"Error: Log file '{file_path}' not found.")
        return

    print("vim: foldmethod=marker foldlevel=0 foldmarker={{{_PAC,MAN_}}} ft=pacmanlog")
    pacman="[PACMAN] Running 'pacman -"
    foldmarker_start="{{{_PAC"
    foldmarker_end="MAN_}}}"
    i = 0
    while i < len(lines):
        line = lines[i]
        if pacman in line:
            j=i+1
            # get the last "Running pacman -" line
            while j < len(lines) and pacman in lines[j]:
                j+=1
            i = j-1

            if i < len(lines):
                # print()
                print(f"{lines[i].rstrip()}{foldmarker_start}")
                i += 1
                while i < len(lines) and pacman not in lines[i]:
                    print(lines[i].rstrip());
                    i += 1

            print(foldmarker_end)
        i += 1




if __name__ == "__main__":
    log_path = sys.argv[1] if len(sys.argv) > 1 else "/var/log/pacman.log"
    process_log(log_path)

