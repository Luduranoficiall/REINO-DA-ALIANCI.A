#!/bin/bash
# Deploy automatizado do REINO DA ALIANCI.A

# 1. Deploy do site
cp -r website/* /var/www/html/

# 2. Deploy do servidor
pm install --prefix server ws
pm restart --prefix server

echo "Deploy completo! Site e servidor online."
