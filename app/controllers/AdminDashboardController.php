<?php
declare(strict_types=1);

class AdminDashboardController extends Controller
{
    public function index(): void
    {
        Auth::requireRole(['ADMIN']);

        $userModel = new User();
        $courseModel = new Course();

        $course = $courseModel->getPrimaryCourse();

        $this->view('admin/dashboard', [
            'pageTitle' => 'Admin Dashboard',
            'studentCount' => $userModel->countStudents(),
            'course' => $course,
            'chapterCount' => $course
                ? $courseModel->getChapterCount((int) $course['id'])
                : 0,
        ]);
    }
}
