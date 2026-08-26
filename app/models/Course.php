<?php
declare(strict_types=1);

class Course extends Model
{
    public function getPrimaryCourse(): ?array
    {
        $stmt = $this->db->query(
            "SELECT * FROM courses WHERE is_active = 1 ORDER BY id LIMIT 1"
        );
        $course = $stmt->fetch();
        return $course ?: null;
    }

    public function getChapterCount(int $courseId): int
    {
        $stmt = $this->db->prepare(
            "SELECT COUNT(*) FROM chapters
             WHERE course_id = :course_id AND is_published = 1"
        );
        $stmt->execute(['course_id' => $courseId]);
        return (int) $stmt->fetchColumn();
    }
}
