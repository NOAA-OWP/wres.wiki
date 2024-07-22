#!/bin/bash

# Takes a single argument: the markdown file to which to add a table of contents.  

filename=$1
tmpfile=/tmp/temporary_file.txt
tmptoc=/tmp/temporary_toc.txt 
END_OF_TOC_MARKER="END OF TABLE OF CONTENTS MARKER, DO NOT DELETE"

echo "Processing file $filename..."

# If there is already a table of contents, then remove it and creat temp file.
grep -Fq "# Table of Contents" $filename
code=$?
if [ $code -eq 0 ]
then
    echo "Found an existing \"Table of Contents\"."

    # If there are at least two lines, create a temporary file by removing ToC
    if [[ $(grep '^#' $filename | wc -l) -ge 2 ]]
    then
        echo "There are at least two headings, proving that the table of contents is meaningful. Now running:"

        # Get the line number for the end of ToC marker and the last line of the file.
        number=$( grep -n "$END_OF_TOC_MARKER" $filename | cut -f1 -d: )
        if [ $? -ne 0 ] 
        then
            echo "A "Table of Contents" was found, but no end-marker, \"$END_OF_TOC_MARKER\"."
            echo "I'm not sure how to process this. Aborting."
            exit 1
        fi

        # Increment the line number by two to jump over the end marker and blank line
        # added in echo statements, below.
        number=$((number+2))
        lastline=$(wc -l < $filename)

        echo "Line number of end of ToC marker is $number. File has $lastline many lines."
        echo "Creating a temp file starting with the line after $number."

        # Copy the file including and after that line number to the temp file.
        sed -n "${number},${lastline}p" $filename > $tmpfile

    # Else, return an error.
    else
        echo "The file appears to only contain a table of contents. That's not good. Erroring out."
        exit 1
    fi
# Otherwise, just create the temp file using what is given.
else
    echo "No table of contents found; adding a new one at the top."
    cp $filename $tmpfile
fi

# Generate the ToC in a temporary file. The GitHub script does not include the ToC in the ToC.
./generate_toc_from_md.sh $filename > $tmptoc

cat $tmptoc > $filename.new
echo "<!--- $END_OF_TOC_MARKER -->" >> $filename.new
echo "" >> $filename.new
cat $tmpfile >> $filename.new

echo "Markdown with ToC has been created in $filename.new"

