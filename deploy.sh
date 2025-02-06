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
