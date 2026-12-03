
#!/bin/bash

set -e

mkdir -p /results /fio-data

OUTPUT="/results/disk-write.txt"
TEST_FILE="/fio-data/fio-test.bin"
EXPECTED_SIZE=4294967296

echo "Benchmark Disk Write - 5 execuções" > "$OUTPUT"

# Verificar se o ficheiro existe e tem 4 GB
if [ ! -f "$TEST_FILE" ] || [ "$(stat -c%s "$TEST_FILE")" -lt "$EXPECTED_SIZE" ]; then

    echo "A criar ficheiro de teste de 4 GB..."

    rm -f "$TEST_FILE"

    fio \
      --name=prepare \
      --filename="$TEST_FILE" \
      --size=4G \
      --rw=write \
      --bs=1M \
      --ioengine=libaio \
      --direct=1 \
      --iodepth=16 \
      --numjobs=1 \
      --end_fsync=1

fi

# Confirmar que o ficheiro foi criado corretamente
if [ ! -f "$TEST_FILE" ] || [ "$(stat -c%s "$TEST_FILE")" -lt "$EXPECTED_SIZE" ]; then
    echo "ERRO: Não foi possível criar o ficheiro de teste."
    exit 1
fi

echo "Ficheiro de teste preparado:"
ls -lh "$TEST_FILE"

# Executar 5 testes de escrita
for i in {1..5}
do
    echo "Execução $i"
    echo "========== Execução $i ==========" >> "$OUTPUT"

    fio \
      --name=write_seq \
      --filename="$TEST_FILE" \
      --size=4G \
      --rw=write \
      --bs=1M \
      --ioengine=libaio \
      --direct=1 \
      --iodepth=16 \
      --numjobs=1 \
      --runtime=30 \
      --time_based \
      --group_reporting \
      >> "$OUTPUT" 2>&1
done

echo "Resultados guardados em $OUTPUT"
