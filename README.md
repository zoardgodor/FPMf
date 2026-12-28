# FPMf
Fish-Package-Manager (fedora version) A dnf package manager manager written in fish

The script is only working on Fedora.

## Usage

Make it executable:
```bash
chmod +x fpmf.fish
```

Execute:
```bash
fish fpmf.fish
```

If you want to install it to /usr/local/bin run this:
```bash
fish fpmf.fish -i
```

After install you can run 'fpmf' command from anywhere in the terminal


First, a menu will appear. The following options are available:

*1. Search for a package, and install it*

You will need to enter a package name. The script will show all the available packages with that name. With numbers. If you want to install one of them, you will need to enter the number of a package. And the script will install that for you.

*2. Search for an installed package, and remove it*

You will need to enter a package name. The script will show all the installed packages with that name. With numbers. If you want to delete one of them, you will need to enter the number of a package. And the script will remove that for you.

*3. Update all packages*

This will update all packages

*4. Update a specific package*

You will need to enter a package name. The script will show all the installed packages with that name. With numbers. If you want to update one of them, you will need to enter the number of the package. And the script will update that package for you.

*5. List all installed packages*

This will list all installed packages

*6. Remove unused packages*

This will remove all unused packages (to free up space)
(sudo dnf autoremove)

*7. Clean package cache*

This will clean the package cache. (to free up space)
(sudo dnf clean all)

## About

This script is written by Zoárd Gódor
