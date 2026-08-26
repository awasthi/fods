<?php
declare(strict_types=1);

class StudentDashboardController extends Controller
{
    public function index(): void
    {
        Auth::requireRole(['STUDENT']);

        $courseModel = new Course();
        $course = $courseModel->getPrimaryCourse();

        $stats = [
            'totalLessons' => 0,
            'completedLessons' => 0,
            'progress' => 0,
        ];

        $chapterCount = 0;

        if ($course) {
            $chapterCount = $courseModel->getChapterCount((int) $course['id']);
            $stats = (new Progress())->dashboardStats(
                Auth::id(),
                (int) $course['id']
            );
        }

        $this->view('student/dashboard', [
            'pageTitle' => 'Student Dashboard',
            'course' => $course,
            'chapterCount' => $chapterCount,
            'stats' => $stats,
        ]);
    }
}
