#!/bin/bash
# Banco de dados
use amazonasDB

echo "1) Qual é a média de produtos comprados por cliente?"
db.compras_clientes.aggregate([
  {
    $group: {
      _id: "$cliente_id",
      total_produtos: { $sum: "$quantidade" }
    }
  },
  {
    $group: {
      _id: null,
      media_por_cliente: { $avg: "$total_produtos" }
    }
  }
]);

echo "2) Quais são os 20 produtos mais populares por estado dos clientes?"
db.compras_clientes.aggregate([
  {
    $group: {
      _id: { estado: "$estado", produto: "$produto.nome" },
      total_vendas: { $sum: "$quantidade" }
    }
  },
  { $sort: { total_vendas: -1 } },
  {
    $group: {
      _id: "$_id.estado",
      produtos: { $push: { nome: "$_id.produto", total: "$total_vendas" } }
    }
  },
  {
    $project: {
      produtos: { $slice: ["$produtos", 20] }
    }
  }
]);

echo "3) Qual é o valor médio das vendas por estado do cliente?"
db.compras_clientes.aggregate([
  {
    $group: {
      _id: "$estado",
      valor_medio: { $avg: "$valor_total" }
    }
  }
]);

echo "4) Quantos de cada tipo de produto foram vendidos nos últimos 30 dias?"
db.compras_clientes.aggregate([
  {
    $match: {
      data_compra: { $gte: "2025-08-31 00:00:00" }
    }
  },
  {
    $group: {
      _id: "$produto.categoria",
      total_vendido: { $sum: "$quantidade" }
    }
  }
]);
