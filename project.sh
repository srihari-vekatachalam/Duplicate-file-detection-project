
#!/bin/bash

for file1 in *.txt
do
    for file2 in *.txt
    do
        # Empty files skip
        if [ ! -s "$file1" ] || [ ! -s "$file2" ]
        then
            continue
        fi

        if [ "$file1" \< "$file2" ]
        then
            hash1=$(sha256sum "$file1" | awk '{print $1}')
            hash2=$(sha256sum "$file2" | awk '{print $1}')

            if [ "$hash1" = "$hash2" ]
            then
                echo "$file1 and $file2 are duplicates"

                read -p "Delete $file2 ? (y/n): " ans

                if [ "$ans" = "y" ] || [ "$ans" = "Y" ]
                then
                    rm -f "$file2"
                    echo "$file2 deleted"
                fi
            fi
        fi
    done
done
