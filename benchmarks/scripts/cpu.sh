#!/bin/bash

mkdir -p /results

OUTPUT="/results/cpu.txt"

echo "Benchmark CPU - 5 execuções" > "$OUTPUT"

for i in {1..5}
do
    echo "Execução $i"

    sysbench cpu \
      --cpu-max-prime=20000 \
      --threads=1 \
      --time=60 \
      run >> "$OUTPUT" 2>&1
done

echo "Resultados guardados em $OUTPUT"