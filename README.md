# daily-commits

Roda na VPS via cron: todo dia faz de 1 a 3 commits (aleatório) no `log.txt`.

- Cron (VPS): `0 12 * * * /root/daily-commits/commit.sh >> /root/daily-commits/cron.log 2>&1`
- O script espera de 0 a 3h antes de commitar, então o horário varia entre 09:00 e 12:00 (Brasília).
- Testar na hora (sem a espera): `ssh vps-denilson "cd ~/daily-commits && sed 's/^sleep \$(( RANDOM % 10800 ))//' commit.sh | bash"`
