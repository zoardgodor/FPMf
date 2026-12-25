#!/usr/bin/env fish

if not type -q dnf
    echo "This script requires dnf package manager"
    exit
end

while true
clear
echo "FPMF - Fish Package Manager for fedora"
echo "----------"
echo "1. Search for a package, and install it"
echo "2. Search for an installed package, and remove it"
echo "3. Update all packages"
echo "4. Update a specific package"
echo "5. List all installed packages"
echo "6. Remove unused packages (to free up space)"
echo "7. Clean package cache (to free up space)"
echo "q. Exit"
echo "----------"
read -P "Select an option (1-7 or q to exit): " option
if test -z "$option"
    echo "No option selected. Exiting."
    exit
end
clear

switch $option
    case 1
        read -P "Search for a package: " package
        if test -z "$package"
            echo "No package name entered."
            sleep 3
            continue
        end
        echo "Searching for package '$package'..."

        set packages (string split \n -- (dnf repoquery --available --qf '%(name)' "*$package*" | string collect))
        set packages (printf '%s\n' $packages | sort -u)

        if test (count $packages) -eq 0
            echo "No packages found for '$package'"
            sleep 3
            continue
        end

        clear

        echo "Found packages:"

        for i in (seq (count $packages))
            echo "$i. $packages[$i]"
        end
        read -P "Select a package to install (or 'q' to cancel): " selection
        if test "$selection" = "q"
            continue
            end
        if not string match -rq '^[0-9]+$' -- "$selection"
            echo "Invalid selection. Please enter a number."
            sleep 3
            continue
        end
        if test "$selection" -lt 1; or test "$selection" -gt (count $packages)
            echo "Selection is out of range."
            sleep 3
            continue
        end

        echo "Installing package '$packages[$selection]'..."
        sudo dnf install "$packages[$selection]"
        read -P "Press Enter to continue..."
    case 2
        read -P "Search for an installed package to remove: " package
        if test -z "$package"
            echo "No package name entered."
            sleep 3
            continue
        end


end
end
end