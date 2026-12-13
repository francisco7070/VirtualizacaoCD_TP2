# Desenvolvimento de Aplicação Web com containers Docker para o segundo trabalho prático de Virtualização e Centros de Dados.

## Benchmarks

Existe uma imagem adicional, `benchmarks`, que inclui as ferramentas `sysbench` e `fio`, utilizadas para realizar testes de desempenho de CPU, RAM e I/O (disco).

### Execução local

Foram realizados localmente os seguintes testes:

**CPU**
```bash
docker compose run --rm benchmarks bash /benchmarks/scripts/cpu.sh
docker compose run --rm benchmarks bash /benchmarks/scripts/cpu_2threads.sh
```

**RAM**

- Leitura:
```bash
docker compose run --rm benchmarks bash /benchmarks/scripts/memory-read.sh
```

- Escrita:
```bash
docker compose run --rm benchmarks bash /benchmarks/scripts/memory-write.sh
```

**I/O (disco)**

- Leitura:
```bash
docker compose run --rm benchmarks bash /benchmarks/scripts/disk-read.sh
```

- Escrita:
```bash
docker compose run --rm benchmarks bash /benchmarks/scripts/disk-write.sh
```

Os resultados destes testes estão guardados em `benchmarks/results/local`.

### Execução na Cloud

Para guardar os resultados dos testes realizados na Cloud, é necessário alterar o volume da imagem `benchmarks` no ficheiro `docker-compose.yml`.

Atualmente:

```yaml
benchmarks:
  ...
  volumes:
    - ./benchmarks/results/local:/results
  ...
```

Substituir por:

```yaml
benchmarks:
  ...
  volumes:
    - ./benchmarks/results/cloud:/results
  ...
```

Desta forma, os resultados dos testes realizados na Cloud serão guardados em `benchmarks/results/cloud`, separados dos resultados obtidos localmente.

## Outras dicas

### Imagens Docker

As imagens Docker utilizadas são disponibilizadas pelo utilizador **francisco7070** no Docker Hub. Todos os utilizadores deverão conseguir utilizá-las.

Caso seja necessário, pode fazer-se o download individual das imagens com os seguintes comandos:

```bash
docker pull francisco7070/vcd-app-frontend:1.2
docker pull francisco7070/vcd-app-backend:1.1
docker pull francisco7070/vcd-benchmarks:1.1
```

### Obter e executar as imagens do Docker Hub

Para descarregar as imagens definidas no `docker-compose.yml` e iniciar os serviços, executar:

```bash
docker compose pull
docker compose up -d
```

**Nota:** É preferível utilizar estes comandos em vez de:

```bash
docker compose up -d --build
```

A opção `--build` força a construção das imagens localmente, enquanto `docker compose pull` obtém as imagens disponibilizadas no Docker Hub.
