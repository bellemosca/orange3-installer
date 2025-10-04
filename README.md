# Instalação do Orange3

Este guia explica como instalar o **Orange3** utilizando o script
`instalar_orange.sh` e descreve suas funcionalidades.

------------------------------------------------------------------------

## 1. Preparação do Script

Primeiro, dê permissão de execução ao script de instalação:

``` bash
chmod +x instalar_orange.sh
```

------------------------------------------------------------------------

## 2. Instalação

### Método Recomendado (via conda/miniforge)

Use o seguinte comando:

``` bash
./instalar_orange.sh
```

### Alternativa Usando pip (Python do Sistema)

Caso prefira utilizar o `pip`:

``` bash
./instalar_orange.sh --method pip
```

------------------------------------------------------------------------

## 3. O Que o Script Faz

O script automatiza a instalação e configuração do **Orange3** com os
seguintes passos:

1.  **Detecta o método de instalação** (`conda` ou `pip`), de acordo com
    o parâmetro fornecido.
2.  **Garante que o diretório local de binários** (`~/.local/bin`)
    exista e o adiciona ao `PATH` se necessário.
3.  **Instala o Orange3**:
    -   Se o método for **conda** (recomendado), cria ou utiliza um
        ambiente `orange3` e instala o Orange3 nele.
    -   Se o método for **pip**, utiliza o Python do sistema para
        instalar o pacote.
4.  **Cria um atalho executável** `orange3` em `~/.local/bin` que:
    -   Ativa automaticamente o ambiente conda (se aplicável).
    -   Inicia a interface gráfica do Orange (**Orange Canvas**).
5.  **Atualiza variáveis de ambiente** no `~/.bashrc` e `~/.zshrc` para
    garantir que os atalhos e o PATH estejam disponíveis em sessões
    futuras do terminal.
6.  Exibe mensagens claras de progresso e conclusão, informando sobre as
    ações realizadas.

------------------------------------------------------------------------

## 4. Atualizar o Ambiente

Após a instalação, **feche e reabra o terminal** ou execute:

``` bash
source ~/.bashrc
```

Isso garante que o `PATH` e os atalhos sejam carregados corretamente.

------------------------------------------------------------------------

## 5. Executar o Orange3

Para iniciar o Orange3, utilize:

``` bash
orange3
```

------------------------------------------------------------------------

## Observações

-   O método recomendado é via **conda/miniforge**, que isola a
    instalação em um ambiente virtual.
-   Se optar pelo método `pip`, certifique-se de ter permissões
    adequadas e que a versão do Python é compatível.
-   Para mais informações e documentação oficial, visite: [Orange3
    Website](https://orangedatamining.com/).
