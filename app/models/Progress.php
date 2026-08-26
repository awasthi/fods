<?php
declare(strict_types=1);

class Progress extends Model
{
    public function dashboardStats(int $studentId, int $courseId): array
    {
        $stmt = $this->db->prepare("
            SELECT COUNT(*)
            FROM lessons l
            INNER JOIN chapters c ON c.id = l.chapter_id
            WHERE c.course_id = :course_id
              AND c.is_published = 1
              AND l.is_published = 1
        ");
        $stmt->execute(['course_id' => $courseId]);
        $totalLessons = (int) $stmt->fetchColumn();

        $stmt = $this->db->prepare("
            SELECT COUNT(*)
            FROM lesson_progress lp
            INNER JOIN lessons l ON l.id = lp.lesson_id
            INNER JOIN chapters c ON c.id = l.chapter_id
            WHERE lp.student_id = :student_id
              AND c.course_id = :course_id
              AND lp.status = 'completed'
        ");
        $stmt->execute([
            'student_id' => $studentId,
            'course_id' => $courseId
        ]);
        $completedLessons = (int) $stmt->fetchColumn();

        $progress = $totalLessons > 0
            ? round(($completedLessons / $totalLessons) * 100)
            : 0;

        return [
            'totalLessons' => $totalLessons,
            'completedLessons' => $completedLessons,
            'progress' => $progress,
        ];
    }
}
