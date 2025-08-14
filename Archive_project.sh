#!/bin/bash


#variavle
PORJECT_PATH=/home/ubuntu/shell/projects
DAYS=10 # Unused in current script
DEPTH=1 # Unused in current script
RUN=0   # Unused in current script

#Check if the main project directory exists
if [ ! -d $PORJECT_PATH ]; then
	echo "Error: Project path does not exist: $PROJECT_PATH"
	exit 1
fi

# Ensure the archive directory exists
if [ ! -d $PORJECT_PATH/archive ]; then
	echo "Archive directory not found. Creating it now..."
	cd $PORJECT_PATH	
	mkdir  archive
else
	 echo "Archive directory already exists."
fi

#checking the size of file
for i in `find $PORJECT_PATH -maxdepth 1 -type f -size +4k`
do 
	#if [ $RUN == 0 ]; then
		gzip -f $i || exit 1
		mv $i*.gz $PORJECT_PATH/archive || exit 1 
#	fi
done
