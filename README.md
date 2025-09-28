# 📊 TechNova Gestão – Banco de Dados SQL

## 📖 Sobre o Projeto
Este é um projeto acadêmico de **modelagem e implementação** de um banco de dados corporativo, desenvolvido em **MySQL**.  
O objetivo é simular o funcionamento de uma empresa de tecnologia, contemplando **departamentos, funcionários, clientes, projetos, tarefas e faturas**.

## 📊 Modelagem do Banco de Dados
A modelagem foi feita utilizando **ferramentas de DER**, representando de forma clara e eficiente o fluxo de informações da empresa.

### 🖼️ Modelo ER
![Modelagem do Banco de Dados](./docs/modelagem.png)

> Imagem ilustrativa do modelo entidade-relacionamento (ER).

## 🗂️ Estrutura das Tabelas
O banco de dados contém as seguintes entidades principais:

- **Departamentos** – cadastro de departamentos e gerentes.
- **Funcionários** – dados pessoais, cargo, salário e departamento.
- **Clientes** – cadastro de clientes e seus contatos.
- **Projetos** – projetos vinculados aos clientes, com gerente responsável.
- **FuncionariosProjetos** – relacionamento N:N entre funcionários e projetos.
- **Tarefas** – atividades vinculadas aos projetos, com responsáveis e status.
- **Faturas** – controle financeiro de valores faturados por cliente e projeto.

## ⚡ Scripts SQL
**Arquivo principal:** [`TechNova.sql`](./TechNova.sql)

O script inclui:  
✅ Criação do banco de dados e tabelas  
✅ Inserção de dados fictícios para testes  
✅ Consultas SQL úteis, como:  

- Projetos ativos com gerente e cliente  
- Receita total por cliente  
- Funcionários que participam de múltiplos projetos  
- Projetos atrasados  

## 🚀 Tecnologias Utilizadas
- **MySQL** – Banco de dados relacional  
- **Workbench / DBeaver** – Execução de scripts e testes  
- **Modelagem DER** – Para representação visual do banco  

## ✍️ Autor
Vinicius Souza Martins  
🔗 [LinkedIn](https://www.linkedin.com/in/vinicius-souza-martins-972567191)

---
📌 *Projeto desenvolvido para fins de estudo e prática de modelagem de banco de dados.*

