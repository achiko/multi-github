# Multi-GitHub Configuration

Git configuration for managing multiple GitHub/Git identities on one machine.

## Structure

```
~/.gitconfig            # Main config with conditional includes
~/.gitconfig-personal   # Personal identity
~/.gitconfig-company    # Company identity
~/code/personal/        # Personal repos use personal identity
~/code/company/         # Company repos use company identity
```

## Identities

| Context  | Name                   | Email                     |
|----------|------------------------|---------------------------|
| Personal | your-personal-username | your-personal@example.com |
| Company  | your-work-username     | your-work@company.com     |

## Installation

```bash
chmod +x install.sh
./install.sh
```

## Manual Installation

1. Copy config files to home directory:
   ```bash
   cp gitconfig ~/.gitconfig
   cp gitconfig-personal ~/.gitconfig-personal
   cp gitconfig-company ~/.gitconfig-company
   ```

2. Create directory structure:
   ```bash
   mkdir -p ~/code/personal ~/code/company
   ```

## Verification

```bash
# Check personal identity
cd ~/code/personal
git config user.email  # Should show your personal email

# Check company identity
cd ~/code/company
git config user.email  # Should show your work email
```

## Notes

- Git Credential Manager (GCM) is used for credential storage
- Git LFS is configured for large file support
- Azure DevOps uses full HTTP path for credential matching
