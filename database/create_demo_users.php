<?php
declare(strict_types=1);

require __DIR__ . '/../config/config.php';
require __DIR__ . '/../core/Database.php';

$db = (new Database())->pdo();

$users = [
    [
        'role_code' => 'ADMIN',
        'name' => 'Course Administrator',
        'email' => 'admin@example.com',
        'roll_no' => null,
        'password' => 'Admin@123',
    ],
    [
        'role_code' => 'STUDENT',
        'name' => 'Demo Student',
        'email' => 'student@example.com',
        'roll_no' => 'FODS001',
        'password' => 'Student@123',
    ],
];

foreach ($users as $user) {
    $roleStmt = $db->prepare("SELECT id FROM roles WHERE role_code = :role_code");
    $roleStmt->execute(['role_code' => $user['role_code']]);
    $roleId = $roleStmt->fetchColumn();

    if (!$roleId) {
        throw new RuntimeException('Role not found: ' . $user['role_code']);
    }

    $stmt = $db->prepare("
        INSERT INTO users
        (role_id, name, email, roll_no, password_hash, is_active)
        VALUES
        (:role_id, :name, :email, :roll_no, :password_hash, 1)
        ON DUPLICATE KEY UPDATE
            name = VALUES(name),
            roll_no = VALUES(roll_no),
            password_hash = VALUES(password_hash),
            is_active = 1
    ");

    $stmt->execute([
        'role_id' => $roleId,
        'name' => $user['name'],
        'email' => $user['email'],
        'roll_no' => $user['roll_no'],
        'password_hash' => password_hash($user['password'], PASSWORD_DEFAULT),
    ]);

    echo "Created/updated: {$user['email']}\n";
}
