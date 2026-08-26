<div class="mb-4">
    <h1 class="h3 mb-1">Admin Dashboard</h1>
    <p class="text-muted mb-0">Course administration and learner monitoring.</p>
</div>

<div class="row g-3 mb-4">
    <div class="col-md-4">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <div class="text-muted small">Active Students</div>
                <div class="display-6 fw-semibold"><?= (int)$studentCount ?></div>
            </div>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <div class="text-muted small">Published Chapters</div>
                <div class="display-6 fw-semibold"><?= (int)$chapterCount ?></div>
            </div>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <div class="text-muted small">Course</div>
                <div class="h5 mt-2">
                    <?= $course ? htmlspecialchars($course['course_code']) : '—' ?>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="card shadow-sm border-0">
    <div class="card-body p-4">
        <h2 class="h5">Version 1 Administration</h2>
        <p class="text-muted mb-0">
            Authentication, roles, course foundation and dashboard statistics are active.
            Content management, quizzes and reporting are the next modules.
        </p>
    </div>
</div>
