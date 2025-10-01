# Projeto NoSQL - Empresa Amazonas

Este projeto simula o uso de **MongoDB** para a empresa fictícia **Amazonas**, do ramo de e-commerce.  
O objetivo é modelar e consultar dados de vendas de clientes para responder perguntas de negócio utilizando o paradigma NoSQL.

---

## 🎯 Contexto
A empresa Amazonas deseja acompanhar os **fluxos de cliques e compras** de seus clientes.  
No momento, a loja vende **livros, CDs e pequenos eletrodomésticos**, mas pode expandir para outros produtos no futuro.

As principais perguntas de negócio são:

1. Qual é a **média de produtos comprados** por cliente?
2. Quais são os **20 produtos mais populares por estado** dos clientes?
3. Qual é o **valor médio das vendas por estado** do cliente?
4. Quantos de cada tipo de produto foram vendidos nos **últimos 30 dias**?

---

## 📌 Decisões de Modelagem

### 1. **Uso de uma única coleção**
- Criou-se uma coleção chamada **`compras_clientes`**, onde cada documento representa uma **compra realizada**.
- Motivo: simplifica as consultas que misturam dados de clientes, produtos e localização, além de dar flexibilidade para inclusão de novos tipos de produtos.

### 2. **Estrutura do documento**
Cada compra segue o formato:

```json
{
  "cliente_id": "C1001",
  "estado": "SP",
  "produto": {
    "produto_id": "P2003",
    "nome": "Liquidificador Oster",
    "categoria": "Eletrodoméstico",
    "preco": 250.00
  },
  "quantidade": 1,
  "valor_total": 250.00,
  "data_compra": "2025-09-20 15:30:00"
}
```

---

### 3. Por que esses campos?

- cliente_id → identificar clientes para cálculos de média e volume de compras.

- estado → necessário para consultas geográficas (valor médio e produtos mais populares por região).

- produto (subdocumento) → permite armazenar informações detalhadas do item sem precisar de múltiplas coleções.

- quantidade → quantificar produtos vendidos por transação.

- valor_total → facilita cálculos de receita e ticket médio.

- data_compra → permite análises temporais (últimos 30 dias, sazonalidade).

### 4. Formato JSON

O JSON foi escolhido porque o MongoDB é nativamente orientado a documentos.

Permite evolução do schema (adição de novos campos ou categorias de produtos) sem necessidade de migração estrutural.

### 5. Consultas em um único arquivo

As quatro perguntas de negócio foram resolvidas via um único script (command_mongo.sh), facilitando a execução sequencial e a análise consolidada.

---

## ▶️ Como Executar

### 1. Importar os dados da coleção no MongoDB:

```
mongoimport --db amazonasDB --collection compras_clientes --file collection_compras_clientes.json --jsonArray
```

### 2. Executar o script de consultas:

```
bash command_mongo.sh
```

---

## ✅ Conclusão

A modelagem escolhida com uma única coleção garante simplicidade, flexibilidade e escalabilidade.
As consultas permitem responder às quatro perguntas de negócio da empresa Amazonas de forma rápida e eficiente, utilizando a força do modelo orientado a documentos do MongoDB.