#!/usr/bin/env bash
# Faz de 1 a 3 commits (aleatório) e envia pro GitHub. Rodado pelo cron da VPS.
set -e
cd "$(dirname "$0")"

# Espera um tempo aleatório (0 a 3h) pra o horário também variar
sleep $(( RANDOM % 10800 ))

git config user.name "gabrielalves939"
git config user.email "69701148+gabrielalves939@users.noreply.github.com"

git pull -q --rebase origin main

N=$(( RANDOM % 3 + 1 ))
for i in $(seq 1 $N); do
  echo "$(date '+%Y-%m-%d %H:%M:%S') - commit $i de $N" >> log.txt
  git add log.txt
  git commit -qm "Atualização diária $(date '+%Y-%m-%d') ($i/$N)"
  sleep $(( RANDOM % 60 + 5 ))
done

git push -q origin main
echo "$(date) - $N commit(s) enviados"
