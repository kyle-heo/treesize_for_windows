# TreeSize CMD

**TreeSize CMD** is a lightweight, portable Windows command-line tool that visualizes directory sizes using a color-coded bar chart. It leverages PowerShell for accurate size calculation and displays the results directly in your terminal.

## Features

- 📊 **Visual Bar Chart**: Quickly identify the largest folders with ASCII-based bars.
- 🎨 **Color-Coded**:
  - 🔴 **Red**: > 70% relative size (Largest)
  - 🟡 **Yellow**: > 30% relative size (Medium)
  - 🟢 **Green**: < 30% relative size (Small)
- 📉 **Sorted Output**: Automatically sorts directories from largest to smallest.
- 📏 **Smart Units**: auto-formats sizes into GB, MB, KB, or Bytes.
- 🚀 **No Installation**: Runs purely on built-in Windows CMD and PowerShell commands.

## Prerequisites

- **OS**: Windows 10/11 (or older versions with PowerShell installed).
- **PowerShell**: Must be enabled (execution policy might need to allow scripts, though this script uses `-ExecutionPolicy Bypass`).

## Installation

1. Clone this repository or simply download the `treesize.cmd` file.
2. Place the file in a directory included in your system `PATH` (e.g., `C:\Windows\System32` or a custom tools folder) to run it from anywhere.

## Usage

### Basic Usage
Run the script without arguments to analyze the current directory:

```cmd
treesize.cmd
```

### Analyze Specific Path
Provide a target directory path as an argument:

```cmd
treesize.cmd "C:\Users\YourName\Downloads"
```

### Output Example

```text
[TreeSize CMD] Analyzing: C:\Projects

node_modules              250.00 MB  [████████████                  ]
src                        25.00 MB  [█                             ]
public                      5.00 MB  [                              ]
...
```

## How It Works -- Internals

The `.cmd` wrapper script seamlessly invokes a PowerShell command that:
1. Iterates through immediate subdirectories of the target path.
2. Recursively calculates the total size of files within each subdirectory.
3. Computes the relative size percentage against the largest folder found.
4. Generates a colored progress bar and formatted size string for display.

## License

This project is open-source and free to use.
