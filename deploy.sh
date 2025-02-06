#!/bin/bash

echo "🚀 Mise en maintenance..."
docker exec -it laravel_11_app php artisan down --render="errors::503"

echo "📂 Récupération du code..."
git pull origin main

echo "📦 Mise à jour des dépendances..."
docker exec -it laravel_11_app composer install --no-interaction --prefer-dist --optimize-autoloader

echo "🏗 Appliquer les migrations..."
docker exec -it laravel_11_app php artisan migrate --force

echo "🧹 Nettoyage du cache..."
docker exec -it laravel_11_app php artisan cache:clear
docker exec -it laravel_11_app php artisan config:cache
docker exec -it laravel_11_app php artisan route:cache
docker exec -it laravel_11_app php artisan view:cache

echo "🔄 Redémarrage de Supervisor..."
docker exec -it laravel_11_supervisor supervisorctl restart all

echo "🚀 Sortie du mode maintenance..."
docker exec -it laravel_11_app php artisan up

echo "✅ Déploiement terminé avec succès !"

if [ $? -ne 0 ]; then
    echo "❌ Échec du déploiement, rollback en cours..."
    PREVIOUS_COMMIT=$(cat .git/previous_version)
    git reset --hard $PREVIOUS_COMMIT
    git pull origin main
    docker-compose up --build -d
    docker exec -it laravel_11_app php artisan migrate:rollback --force
    docker exec -it laravel_11_supervisor supervisorctl restart all
    echo "✅ Rollback terminé !"
    exit 1
fi
