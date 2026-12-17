#!/bin/bash

N=$1

for i in $(seq 1 $N); do
    incus launch images:ubuntu/24.04 "node$i"
done

for i in $(seq 1 $N); do
    until [ -n "$(incus list "node$i" -c 4 -f csv)" ]; do
        sleep 1
    done
done

incus list -c n4

echo "Deleting Nodes..."
for i in $(seq 1 $N); do
    incus delete --force "node$i"
done