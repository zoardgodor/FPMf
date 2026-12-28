#!/usr/bin/env fish

if not type -q dnf
    echo "This script requires dnf package manager"
    exit
end

function install
    set dir (dirname (status -f))
    set idir "/usr/local/bin"
    set ipath "/usr/local/bin/fpmf"

    if not test -d $idir
        sudo mkdir -p $idir
    end

    sudo cp $dir/fpmf.fish $ipath
    sudo chmod +x $ipath
end

switch "$argv[1]"
    case "--help" "-h"
        echo "Normal usage: fish fpmf.fish or fpmf if you installed it"
        echo ""
        echo "Options:"
        echo "  --help, -h: Show this help message (fish fpmf.fish --help)"
        echo "  --install, -i: Install fpmf to /usr/local/bin (fish fpmf.fish --install)"
        exit
    case "--install" "-i"
        install
        exit
    case ""
    case "*"
        echo "Unknown option: $argv[1]"
        echo "Use --help or -h for help"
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

        set packages (dnf repoquery --available --qf '%{name}\n' "*$package*" | sort -u)
        set packages (printf '%s\n' $packages | sort -u)

        if test (count $packages) -eq 0
            echo "No packages found for '$package'"
            sleep 3
            continue
        end

        clear

        echo "Found packages:"

        for i in (seq (count $packages))
            printf '%d. %s\n' $i "$packages[$i]"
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

        # set which (which $packages[$selection])
        # if test -n "$which"
        #     echo "Package '$packages[$selection]' is already installed."
        #     sleep 3
        #     continue
        # end

        # if type -q '$packages[$selection]'
        #     echo "Package '$package

        echo "Installing package '$packages[$selection]'..."
        sudo dnf install "$packages[$selection]"
        echo ""
        read -P "Press Enter to continue..."
    case 2
        read -P "Search for an installed package to remove: " package
        if test -z "$package"
            echo "No package name entered."
            sleep 3
            continue
        end
        echo "Searching for installed package '$package'..."
        set result (dnf repoquery --installed --qf '%{name}\n' "*$package*" | sort -u)
        if test -z "$result"
            echo "No installed packages found for '$package'"
                sleep 3
            continue
            end
            clear
            echo "Installed packages found for '$package':"
            for i in (seq (count $result))
                printf '%d. %s\n' $i "$result[$i]"
            end

            read -P "Enter the number of the package to remove (or 'q' to cancel): " remove
            if test -z "$remove"
                echo "No number entered"
                sleep 3
                continue
            end
            if test "$remove" = "q"
                continue
            end

            if not string match -rq '^[0-9]+$' -- "$remove"
                echo "Invalid selection"
                sleep 3
                continue
            end

            if test "$remove" -lt 1; or test "$remove" -gt (count $result)
                echo "Invalid selection"
                sleep 3
                continue
            end
            sudo dnf remove "$result[$remove]"
            sleep 3
        echo ""
        read -P "Press enter to continue..."
    case 3
        sudo dnf upgrade --refresh
        echo ""
        read -P "Press enter to continue..."
    case 4
        read -P "Search for an installed package to upgrade: " package
        if test -z "$package"
            echo "No package entered"
            sleep 3
            continue
        end
        echo "Searching for installed package '$package'..."
        set result (dnf repoquery --installed --qf '%{name}\n' "*$package*" | sort -u)
        if test -z "$result"
            echo "No installed packages found for '$package'"
            sleep 3
            continue
        end
        clear
        echo "Installed packages found for '$package':"
        for i in (seq (count $result))
            printf '%d. %s\n' $i "$result[$i]"
        end
        
        read -P "Enter the number of the package to upgrade (or 'q' to cancel): " upgrade
        if test -z "$upgrade"
            echo "No number entered"
            sleep 3
            continue
        end
        if test "$upgrade" = "q"
            continue
        end
        if not string match -rq '^[0-9]+$' -- "$upgrade"
            echo "Invalid selection"
            sleep 3
            continue
        end
        if test "$upgrade" -lt 1; or test "$upgrade" -gt (count $result)
            echo "Invalid selection"
            sleep 3
            continue
        end
        sudo dnf upgrade "$result[$upgrade]"
        echo ""
        read -P "Press enter to continue..."
    case 5
        dnf list --installed
        echo ""
        read -P "Press enter to continue..."
    case 6
        sudo dnf autoremove
        echo ""
        read -P "Press enter to continue..."
    case 7
        sudo dnf clean all
        echo ""
        read -P "Press enter to continue..."
    case q
        exit
    case Q
        exit
    case '*'
        echo "Invalid option."
        sleep 3
end
end