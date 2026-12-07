# Config
alias fishali='nvim ~/dotfiles/fish/.config/fish/conf.d/aliases.fish'

# Codex
alias codex-personal='env CODEX_HOME="$HOME/.codex-personal" codex'
alias codex-personal-login='env CODEX_HOME="$HOME/.codex-personal" codex login'

# Navigation
alias personal='cd ~/Projects/Personal'
alias codniv='cd ~/Projects/Work/Codniv'

# MailSense
alias msbe='cd ~/Projects/Personal/MailSense-be'
alias msfe='cd ~/Projects/Personal/mailsense-nextjs'

# Advotech
alias abe='cd ~/Projects/Work/Codniv/advotech-be'
alias afe='cd ~/Projects/Work/Codniv/advotech-fe-mono-repo'

# HRM
alias pbe='cd ~/Projects/Work/Codniv/hrm/codniv-app-be'
alias pfe='cd ~/Projects/Work/Codniv/hrm/codniv-app-dash'

# HRM Superadmin
alias psbe='cd ~/Projects/Work/Codniv/hrm-superadmin/codniv-hrm-superadmin-be'
alias psfe='cd ~/Projects/Work/Codniv/hrm-superadmin/codniv-hrm-superadmin-fe'

# PHMIS
alias phbe='cd ~/Projects/Work/Codniv/phmis-be'
alias phfe='cd ~/Projects/Work/Codniv/phmis-fe'

# Git
alias gs='git status'
alias gc='git checkout'
alias gt='git log --since="midnight" --author="$(git config user.name)" --oneline'

# Docker Postgres
alias pg12='pgcli -h localhost -p 5433 -U asura'
alias pg16='pgcli -h localhost -p 5432 -U asura'

# Docker Mysql
alias mysql9root='docker exec -it mysql9 mysql -u root -p'
alias mysql9='mysql -h 127.0.0.1 -u dev_user -p'

# Secrets
alias advo-pass='copy-secret advotect-prod-pass'
alias git-pass='copy-secret github-server-token'
alias prod-dev-pass='copy-secret prod-dev-pass'
alias prod-token='copy-secret gitlab-codniv-prod'

# Daily updates
alias dupd='nvim ~/Projects/Work/Codniv/daily-updates.txt'
alias duc='copy < ~/Projects/Work/Codniv/daily-updates.txt'

# Misc
alias gen-uuid='cat /proc/sys/kernel/random/uuid'
alias ls='eza -al --color=always --group-directories-first --icons'
alias sn='shutdown now'
