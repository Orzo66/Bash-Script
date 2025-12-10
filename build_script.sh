#!/bin/bash

echo "Welcome! Beginning the Build!"
firstline=$(head -n1 source/changelog.md)
read -a splitfirstline <<< $firstline
version=${splitfirstline[1]}
echo "You are building version" $version
echo 'Do you want to continue? Enter "1" for YES to continue or "0" for NO to exit.'
read versioncontinue

if [ $versioncontinue -eq 1 ]
then
  echo "OK"
  for filename in source/*
  do
    if [ "$filename" == "source/secretinfo.md" ]
    then
      echo "Not copying" $filename
    else
      echo "Copying" $filename
      cp $filename build/.
    fi
  done
  cd build/
	echo "Build version $version contains:"
	ls
  cd ../
else
  echo "Please come back when you are ready to move forward with this version."
fi