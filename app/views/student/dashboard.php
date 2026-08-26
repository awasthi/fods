<div class="d-flex justify-content-between align-items-start mb-4">
    <div>
        <h1 class="h3 mb-1">Student Dashboard</h1>
        <p class="text-muted mb-0">
            Welcome, <?= htmlspecialchars(Auth::user()['name']) ?>
        </p>
    </div>
</div>

<?php if (!$course): ?>
    <div class="alert alert-warning">No active course is available.</div>
<?php else: ?>

<div class="row g-3 mb-4">
    <div class="col-md-4">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <div class="text-muted small">Overall Progress</div>
                <div class="display-6 fw-semibold"><?= (int)$stats['progress'] ?>%</div>
                <div class="progress mt-3" role="progressbar">
                    <div
                        class="progress-bar"
                        style="width: <?= (int)$stats['progress'] ?>%"
                    ></div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <div class="text-muted small">Lessons Completed</div>
                <div class="display-6 fw-semibold">
                    <?= (int)$stats['completedLessons'] ?>
                    <span class="fs-5 text-muted">
                        / <?= (int)$stats['totalLessons'] ?>
                    </span>
                </div>
            </div>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <div class="text-muted small">Course Chapters</div>
                <div class="display-6 fw-semibold"><?= (int)$chapterCount ?></div>
            </div>
        </div>
    </div>
</div>

<div class="card shadow-sm border-0">
    <div class="card-body p-4">
        <div class="small text-uppercase text-muted fw-semibold mb-2">
            Your Course
        </div>
        <h2 class="h4"><?= htmlspecialchars($course['course_name']) ?></h2>
        <p class="text-muted"><?= htmlspecialchars($course['description']) ?></p>
        <button class="btn btn-primary" disabled>
            Course content engine comes in Version 2
        </button>
    </div>
</div>

<?php endif; ?>
