#!/bin/bash

mkdir -p /results

OUTPUT="/results/cpu_2threads.txt"

echo "Benchmark CPU (2 threads) - 5 execuções" > "$OUTPUT"

for i in {1..5}
do
    echo "Execução $i"

    sysbench cpu \
      --cpu-max-prime=20000 \
      --threads=2 \
      --time=60 \
      run >> "$OUTPUT" 2>&1
done

echo "Resultados guardados em $OUTPUT"