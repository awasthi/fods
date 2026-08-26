<?php
declare(strict_types=1);

class User extends Model
{
    public function findByEmail(string $email): ?array
    {
        $sql = "
            SELECT
                u.id,
                u.name,
                u.email,
                u.roll_no,
                u.password_hash,
                u.is_active,
                r.role_code
            FROM users u
            INNER JOIN roles r ON r.id = u.role_id
            WHERE u.email = :email
            LIMIT 1
        ";

        $stmt = $this->db->prepare($sql);
        $stmt->execute(['email' => $email]);

        $row = $stmt->fetch();
        return $row ?: null;
    }

    public function updateLastLogin(int $userId): void
    {
        $stmt = $this->db->prepare(
            "UPDATE users SET last_login = NOW() WHERE id = :id"
        );
        $stmt->execute(['id' => $userId]);
    }

    public function countStudents(): int
    {
        $sql = "
            SELECT COUNT(*)
            FROM users u
            INNER JOIN roles r ON r.id = u.role_id
            WHERE r.role_code = 'STUDENT'
              AND u.is_active = 1
        ";
        return (int) $this->db->query($sql)->fetchColumn();
    }
}
