# Processador MIPS Monociclo em SystemVerilog

Este projeto consiste no desenvolvimento, implementação e teste de um sistema digital completo: um processador baseado na arquitetura **MIPS (Microprocessor without Interlocked Pipeline Stages)** em sua versão monociclo. O projeto foi integralmente descrito em **SystemVerilog**, simulado e, por fim, sintetizado e validado em hardware físico utilizando um kit **FPGA DE2-115**.

Projeto desenvolvido como trabalho final da disciplina de Laboratório de Sistemas Computacionais: Arquitetura e Organização de Computadores na Universidade Federal de São Paulo (UNIFESP).

## Arquitetura e Componentes

O processador foi projetado utilizando a **Arquitetura Harvard** (memórias de dados e instruções separadas) e contempla o desenvolvimento do *Datapath* (Caminho de Dados) e da Unidade de Controle. Os principais módulos desenvolvidos (nível RTL) incluem:

* **Unidade de Processamento (UP):** Banco de Registradores, Unidade Lógica e Aritmética (ULA), Contador de Programa (PC), Extensor de Sinal e Multiplexadores.
* **Unidade de Controle (UC):** Lógica combinacional para decodificação de instruções e controle de fluxo, incluindo a UC da ULA.
* **Memórias:** Implementação da Memória de Instruções (ROM) e Memória de Dados (RAM).
* **Módulos Auxiliares de Hardware:** Divisor de clock e Debouncer para interação segura com os botões físicos da FPGA.

## Validação e Testes

O processador foi rigorosamente testado em duas etapas:
1. **Simulação (ModelSim):** Testbenches individuais para cada módulo e simulação do sistema completo (waveforms disponíveis na documentação), garantindo a integridade dos sinais de controle e da execução das instruções.
2. **Hardware Físico (Quartus Prime / FPGA):** O sistema foi mapeado para a placa Altera Cyclone IV (DE2-115). Para validar o conjunto de instruções, um algoritmo de cálculo da **Sequência de Fibonacci** foi executado com sucesso diretamente no hardware.

## Estrutura do Repositório

* `/src`: Códigos-fonte em SystemVerilog (`.sv`) contendo as descrições de hardware de todos os módulos do processador.
* `/quartus`: Arquivo de arquivamento do projeto (`.qar`) para importação direta no software Intel Quartus Prime, contendo o mapeamento de pinos (Pin Planner) para a placa DE2-115.
* `/docs`: Documentação completa do projeto, incluindo a apresentação de slides executiva e um relatório detalhado (100 páginas) com a fundamentação teórica, esquemáticos do datapath, formatos de instruções e análise gráfica das simulações.

## Tecnologias Utilizadas
* **Linguagem de Descrição de Hardware (HDL):** SystemVerilog
* **Síntese e Mapeamento:** Intel Quartus Prime
* **Simulação:** ModelSim
* **Hardware:** Kit FPGA Altera DE2-115 (Cyclone IV)
