# CRUSH.md - Coding Guidelines for rules-cdk8s

This document outlines essential commands and style guidelines for contributors.

## Build/Test Commands

*   **Full Build:** `bazel build //...`
*   **Run All Tests:** `bazel test //...`
*   **Run Single Test:** `bazel test //path/to/package:target_name`
*   **Update BUILD files:** `bazel run //:gazelle`

## Linting & Formatting

*   **Install pre-commit hooks:** `pre-commit install`
*   **Format Starlark files:** `buildifier` (enforced by pre-commit)
*   **Format other files (e.g., Markdown, JSON):** `prettier` (enforced by pre-commit)
*   **Format YAML files:** `yamlfmt` (enforced by pre-commit)
*   **Check for typos:** `typos` (enforced by pre-commit)

## Code Style Guidelines

*   **Formatting:** Adhere to `buildifier`, `prettier`, and `yamlfmt` conventions. Pre-commit hooks will automatically apply these.
*   **Commit Messages:** Follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) specifications. This is enforced by `commitizen` pre-commit hook.
*   **Dependencies:** Utilize Bazel's Bzlmod (`--enable_bzlmod`). Ensure `MODULE.bazel.lock` is always up-to-date and committed.
*   **Imports, Naming Conventions, Error Handling, Types:** Follow common best practices and the style of existing code in the project. No explicit project-specific rules were found for these categories.