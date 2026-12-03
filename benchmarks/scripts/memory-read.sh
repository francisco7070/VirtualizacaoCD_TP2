#!/bin/bash

mkdir -p /results

OUTPUT="/results/memory-read.txt"

echo "Benchmark Memory Read - 5 execuções" > "$OUTPUT"

for i in {1..5}
do
    echo "Execução $i"

    sysbench memory \
      --memory-block-size=1M \
      --memory-total-size=10G \
      --memory-oper=read \
      run >> "$OUTPUT" 2>&1
done

echo "Resultados guardados em $OUTPUT"