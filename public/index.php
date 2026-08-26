<?php
declare(strict_types=1);

require __DIR__ . '/../config/config.php';

spl_autoload_register(function (string $class): void {
    $paths = [
        __DIR__ . '/../core/' . $class . '.php',
        __DIR__ . '/../app/controllers/' . $class . '.php',
        __DIR__ . '/../app/models/' . $class . '.php',
    ];

    foreach ($paths as $file) {
        if (file_exists($file)) {
            require $file;
            return;
        }
    }
});

$router = new Router();

$router->get('/', [AuthController::class, 'showLogin']);
$router->get('/login', [AuthController::class, 'showLogin']);
$router->post('/login', [AuthController::class, 'login']);
$router->get('/logout', [AuthController::class, 'logout']);

$router->get('/student/dashboard', [StudentDashboardController::class, 'index']);
$router->get('/admin/dashboard', [AdminDashboardController::class, 'index']);

$router->dispatch();
