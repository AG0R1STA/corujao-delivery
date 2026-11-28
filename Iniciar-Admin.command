#!/bin/bash
cd "$(dirname "$0")"
echo "========================================"
echo "  CORUJAO DELIVERY - PAINEL ADMIN"
echo "========================================"
echo

if ! command -v node &> /dev/null; then
  echo "Node.js nao encontrado. Instale em https://nodejs.org"
  read -p "Pressione Enter para sair..."
  exit 1
fi

if [ ! -d "node_modules" ]; then
  echo "Instalando dependencias..."
  npm install
fi

lsof -ti:3001 | xargs kill -9 2>/dev/null
lsof -ti:5173 | xargs kill -9 2>/dev/null

npm run server &
sleep 2
npm run dev &
sleep 4

open "http://localhost:5173/admin"
echo
echo "Admin aberto em http://localhost:5173/admin"
echo "Senha padrao: 1234"
echo "Mantenha este terminal aberto."
wait
