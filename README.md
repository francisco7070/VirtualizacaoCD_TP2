Situação atual:
Existe mais uma imagem "benchmarks". São instalados sysbench, fio para CPU, RAM e I/O.

Localmente foi feito: \

CPU
docker compose run --rm benchmarks bash /benchmarks/scripts/cpu.sh \

RAM
docker compose run --rm benchmarks bash /benchmarks/scripts/memory-read.sh \
docker compose run --rm benchmarks bash /benchmarks/scripts/memory-write.sh \

I/O
docker compose run --rm benchmarks bash /benchmarks/scripts/disk-read.sh \
docker compose run --rm benchmarks bash /benchmarks/scripts/disk-write.sh \

Estes resultados estão guardados em benchmarks/results/local.

## Para a Cloud

Em docker-compose.yml em:
  benchmarks:
    ...
    volumes:
      - ./benchmarks/results/local:/results
    ...

Substituir por:
    - ./benchmarks/results/cloud:/results

## Outras dicas

As imagens são do utilizador francisco7070. É suposto todos conseguirem usar essas.

Pode ou não ser preciso fazer:
docker pull francisco7070/vcd-app-frontend:1.1 
docker pull francisco7070/vcd-app-backend:1.1
docker pull francisco7070/vcd-benchmarks:1.1

Fazer isto para utilizar as imagens do DockerHub: \
docker compose pull \
docker compose up -d \

(docker compose up -d --build: constroi as imagens localmente, o anterior é melhor)
