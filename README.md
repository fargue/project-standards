# Project Standards

This repository provides a centralized set of AI standards and a utility script to enforce them across various projects.

## Overview

The purpose of this project is to maintain consistent coding and commit standards when working with AI coding assistants. It defines global rules in a `.cursorrules` file and provides a script to easily apply these rules to any local project repository via symlinking.

## Files

- **`.cursorrules`**: The core rules file. It defines requirements for:
  - **Markdown Linting**: Enforcing standard markdownlint rules and auto-fixing violations before commits.
  - **Shell Script Validation**: Ensuring all scripts include a shebang (`#!/bin/sh`) and `set -e` for fail-fast safety.
  - **Secret Scanning**: Preventing the commit of sensitive information like passwords, API keys, and internal IPs.

- **`.editorconfig`**: A standard configuration file that helps enforce consistent coding styles across multiple editors and IDEs (e.g., indentation size, end-of-line characters).

- **`.gitignore`**: A standard Git ignore file that provides comprehensive common rules for ignoring logs, build directories, system files, and IDE configurations.

- **`apply-standards.sh`**: A shell script utility to apply these standards to a target directory. It generates the `.cursorrules` file and copies the `.editorconfig` and `.gitignore` files if they do not already exist.

## Usage

To apply the standards to a specific project, run the `apply-standards.sh` script and optionally provide the target directory. If no directory is provided, it defaults to the current working directory (`$PWD`).

```bash
# Apply to a specific directory
./apply-standards.sh /path/to/target/project

# Apply to the current directory
./apply-standards.sh
```

### Extending Rules Locally

If a target project requires custom rules on top of the global standards, you can create a `.cursorrules.local` file in the root of that project. When you run `apply-standards.sh`, it will automatically append the contents of your local file into the final generated `.cursorrules` file.
