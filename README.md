# bd
Conexión:
```
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=laravel
DB_USERNAME=root
DB_PASSWORD=
```

En MySQL:
```
CREATE DATABASE laravel;
USE laravel;
```

Pasos:
1. Clonar 
2. Crear un archivo .env de ser necesario
3. 
```
composer install
php artisan keys:generate
php artisan migrate
php artisan bd:seed
php artisan serve
```
