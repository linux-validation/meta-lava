#!/bin/sh

cd $1
for src in $(find -name "*.js")
do
  dst=$(echo $src | sed 's#.js$#.min.js#')
  echo "$src => $dst"
  uglifyjs $src -o $dst -c -m
done
