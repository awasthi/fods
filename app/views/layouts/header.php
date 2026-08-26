<?php
$user = Auth::user();
$title = $pageTitle ?? APP_NAME;
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= htmlspecialchars($title) ?> | <?= htmlspecialchars(APP_NAME) ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="<?= BASE_URL ?>/css/app.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand fw-semibold" href="<?= BASE_URL ?>/">
            FODS LMS
        </a>

        <?php if ($user): ?>
            <div class="ms-auto d-flex align-items-center gap-3 text-white">
                <span><?= htmlspecialchars($user['name']) ?></span>
                <a class="btn btn-outline-light btn-sm" href="<?= BASE_URL ?>/logout">Logout</a>
            </div>
        <?php endif; ?>
    </div>
</nav>

<main class="container py-4">
