# Ansible role skeleton

## Description
This repository contains a generic Ansible role skeleton. It is intended to be used in order to have an easy to create, uniformed role structure.

It is intended to fil all needs for any new role that is created.

## Usage
### Creation of a new role
The creation of a new role can be done by executing (in your project `roles/` directory):
```shell
git clone --depth 1 --branch master <REPO> <ROLE_FOLDER> && rm -rf <ROLE_FOLDER>/.git
```

### Rename and edit the role's README.md file
Replace the skeleton's README.md file (this file) with your role's README.md file:
```shell
mv README.md.tpl README.md
```

## Skeleton directory structure
### `README.md`
This file is intended to document the role.

It should describe the role purpose, its scope, the main variables, usage examples, supported platforms, and any important implementation notes.

It should become the main entry point for users and maintainers.

### `defaults/`
This directory contains the default variables of the role.

File:
* `defaults/main.yml`
Variables defined here are meant to be overridden when needed by inventories, playbooks, or other higher-precedence variable sources.

This is the appropriate place for user-facing role parameters.

### `vars/`
This directory contains role variables that are usually considered internal.

File:
* `vars/main.yml`
It is commonly used for fixed values, internal mappings, or technical variables that support the role implementation.

Variables placed here are generally not intended to be overridden in normal usage.

### `tasks/`
This directory contains the role execution logic.

File:
* `tasks/main.yml`
This file acts as the entry point of the role. In simple roles, it may contain the full implementation. In larger roles, it can later be used to include or import additional task files.

The skeleton intentionally does not create extra task files by default. They should be added only when the role complexity justifies it.

### `handlers/`
This directory contains handlers.

File:
* `handlers/main.yml`
Handlers are tasks triggered by notifications, typically when a change occurs and a follow-up action is required, such as restarting or reloading a service.

### `templates/`
This directory is intended for Jinja2 templates.

It should be used for files that need to be dynamically rendered from variables before being deployed to managed hosts.

Typical examples include configuration files, scripts, or service unit fragments.

The directory is empty by default because not all roles require templates.

### `files/`
This directory is intended for static files.

Files placed here are copied as-is to managed hosts, without template rendering.

Typical examples include static configuration files, scripts, certificates, archives, or other binary assets.

The directory is empty by default because not all roles require static content.

### `meta/`
This directory contains role metadata.

File:
* `meta/main.yml`

It is typically used to describe the role, supported platforms, dependencies, author information, and Galaxy-related metadata.

Even for internal roles, keeping this directory helps standardize role definition and dependency declaration.

### `tests/`
This directory contains minimal test assets for the role.

Files:
* `tests/inventory`
* `tests/test.yml`

It provides a simple starting point for role testing in isolation.

This can be useful for local validation, quick execution checks, or later integration into CI pipelines.

## Working principles
This skeleton is designed to support a gradual and maintainable workflow.

## Recommended usage:
* start with the provided structure only
* implement the first role logic in `tasks/main.yml`
* populate `defaults/main.yml` and `vars/main.yml` only when variables are actually needed
* use `handlers/main.yml` only when notifications become necessary
* add content to `templates/` and `files/` only when the role manages real artifacts
* extend the task structure only when readability or maintenance requires it
* keep `README.md` updated as the role evolves

## Design intent
This skeleton is based on a few simple principles:
* consistency: all roles follow the same base structure
* clarity: each directory has a dedicated purpose
* progressive growth: the role starts small and expands only when necessary
* maintainability: a predictable layout makes roles easier to read, review, and reuse

## Summary
This skeleton should be seen as a controlled starting point.

It provides enough structure to work cleanly from the beginning, while deliberately avoiding unnecessary files or premature complexity.

The initial state remains intentionally minimal:
* all files are empty
* `tasks/` contains only `main.yml`

Additional files and logic should be introduced only when they bring clear value to the role.

## Role creation best practices
The following guidelines help keep Ansible roles consistent, readable, and easy to maintain.

### Scope
A role should have a clear and limited responsibility.

Avoid building roles that manage too many unrelated concerns at once.

### Variable naming
All role variables should be prefixed with the role name.

Example:
```yaml
my_role_enabled: true
my_role_packages: []
my_role_config_file: /etc/my_role/my_role.conf
```

Avoid generic names such as:
```yaml
enabled: true
packages: []
config_file: /etc/example.conf
```

This prevents naming collisions with other roles or inventories.

### Variable placement
Use `defaults/main.yml` for variables that users are expected to override.

Use `vars/main.yml` for internal variables only.

A common convention is to use a double underscore for internal variables:
```yaml
my_role__service_name: my-role
my_role__config_dir: /etc/my_role
```

### Defaults
Provide sensible default values whenever possible.

A role should work with minimal input unless some values are truly mandatory.

### Required variables
If a variable must be provided, document it clearly and validate it early.

Use assertions to fail fast with explicit messages.

### Tasks
Keep `tasks/main.yml` simple.

For small roles, it can contain the full logic. For larger roles, it should act as an entry point and import additional task files only when needed.

### Task naming
Use clear and explicit task names.

Example:
```yaml
- name: Deploy application configuration file
```

### Idempotency
Roles should be safe to run multiple times.

Prefer Ansible modules over raw commands whenever possible, and avoid unnecessary changes.

### Modules over shell
Use native Ansible modules whenever they exist.

Use `command` or `shell` only when there is no suitable module.

### Handlers
Use handlers for actions that should only happen after a change, such as restarting or reloading a service.

### Files and templates
Use:
* `files/` for static files copied as-is
* `templates/` for Jinja2-rendered files

Keep that separation clear.

### Documentation
Keep `README.md` updated.

At minimum, document:
* the role purpose
* important variables
* required variables
* supported platforms
* usage examples

### Testing
Keep at least a minimal test setup so the role can be executed in isolation.

### Simplicity
Start simple.

Do not add extra task files, variables, or logic until they are actually needed.

### Consistency
Use the same conventions across all roles.

Consistency is one of the main factors that makes a role collection easier to understand and maintain.