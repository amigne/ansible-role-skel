# Role: my_role

## Description
Describe the role, its purpose, what it installs/configures, and its limitations.

## Requirements
- Ansible >= 2.15
- Supported systems: Debian / RedHat / Ubuntu / Rocky / etc.

## Variables

### Defaults
See `defaults/main.yml`

### Vars
See `vars/main.yml`

## Dependencies
None

## Example Playbook
```yaml
- hosts: all
  become: true
  roles:
    - role: my_role
      vars:
        my_role_manage_service: true
```