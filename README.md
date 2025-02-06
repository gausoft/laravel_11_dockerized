# Laravel 11 Dockerized Application

Ce projet Dockerise une application Laravel 11 avec PostgreSQL, Nginx et Supervisor.

## Prérequis

- Docker
- Docker Compose

## Installation

1. Clonez le dépôt :
    ```sh
    git clone https://github.com/gausoft/laravel_11_dockerized.git
    cd laravel_11_dockerized
    ```

2. Copiez le fichier [.env.example](http://_vscodecontentref_/1) en [.env](http://_vscodecontentref_/2) et modifiez les variables d'environnement si nécessaire :
    ```sh
    cp .env.example .env
    ```

3. Construisez et démarrez les conteneurs Docker :
    ```sh
    docker-compose up --build -d
    ```

4. Installez les dépendances Composer :
    ```sh
    docker exec -it laravel_11_app composer i
    ```

5. Générez la clé de l'application Laravel :
    ```sh
    docker exec -it laravel_11_app php artisan key:generate
    ```

6. Exécutez les migrations de la base de données :
    ```sh
    docker exec -it laravel_11_app php artisan migrate
    ```

7. Accédez à l'application via votre navigateur à l'adresse [http://localhost:8080](http://localhost:8080).

## Déploiement

Pour déployer l'application sur un serveur, suivez les étapes ci-dessous :

1. Assurez-vous que Docker et Docker Compose sont installés sur le serveur.

2. Clonez le dépôt sur le serveur :
    ```sh
    git clone https://github.com/gausoft/laravel_11_dockerized.git
    cd laravel_11_dockerized
    ```

3. Copiez le fichier [.env.example](http://_vscodecontentref_/3) en [.env](http://_vscodecontentref_/4) et modifiez les variables d'environnement pour le serveur de production.

4. Exécutez le script de déploiement :
    ```sh
    ./deploy.sh
    ```

Ce script effectuera les actions suivantes :
- Mettra l'application en mode maintenance.
- Récupérera le code le plus récent depuis le dépôt.
- Mettra à jour les dépendances Composer.
- Appliquera les migrations de la base de données.
- Nettoiera le cache.
- Redémarrera Supervisor.
- Sortira l'application du mode maintenance.

## Structure des Conteneurs

- **app** : Conteneur PHP-FPM exécutant l'application Laravel.
- **nginx** : Conteneur Nginx servant l'application.
- **db** : Conteneur PostgreSQL pour la base de données.
- **supervisor** : Conteneur Supervisor gérant les tâches en arrière-plan.

## Configuration

Les fichiers de configuration principaux sont :
- [.env](http://_vscodecontentref_/5) : Variables d'environnement de l'application.
- [docker-compose.yml](http://_vscodecontentref_/6) : Configuration des services Docker.
- [default.conf](http://_vscodecontentref_/7) : Configuration Nginx.
- [supervisord.conf](http://_vscodecontentref_/8) : Configuration Supervisor.

## Journalisation

Les journaux de l'application sont disponibles dans le répertoire [logs](http://_vscodecontentref_/9).

## Contribution

Les contributions sont les bienvenues. Veuillez soumettre une pull request pour toute amélioration ou correction.

## Licence

Ce projet est sous licence MIT. Voir le fichier LICENSE pour plus de détails.
