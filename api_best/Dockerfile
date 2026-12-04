FROM elixir:latest

# Installation des dépendances nécessaires
RUN apt-get update && \
    apt-get install -y build-essential git python3

# Configuration de l'environnement (par exemple, "dev" ou "prod")
ENV MIX_ENV=dev

# Définition du répertoire de travail
WORKDIR /app

# Copie des fichiers de configuration et des dépendances
COPY mix.exs mix.lock ./
COPY config config
RUN mix do deps.get, deps.compile

# Copie des fichiers de l'application
COPY priv priv
COPY lib lib
COPY start.sh start.sh

# Exposition du port 4000
EXPOSE 4000 

# Commande pour démarrer l'application
CMD ["sh", "start.sh"]