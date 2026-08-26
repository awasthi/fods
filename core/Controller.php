<?php
declare(strict_types=1);

class Controller
{
    protected function view(string $view, array $data = []): void
    {
        extract($data);
        $viewFile = __DIR__ . '/../app/views/' . $view . '.php';

        if (!file_exists($viewFile)) {
            http_response_code(500);
            exit('View not found: ' . htmlspecialchars($view));
        }

        require __DIR__ . '/../app/views/layouts/header.php';
        require $viewFile;
        require __DIR__ . '/../app/views/layouts/footer.php';
    }

    protected function redirect(string $path): never
    {
        header('Location: ' . BASE_URL . '/' . ltrim($path, '/'));
        exit;
    }
}
