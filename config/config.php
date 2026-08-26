<?php
declare(strict_types=1);

define('APP_NAME', 'Foundations of Data Science LMS');
define('BASE_URL', 'http://localhost/fods_lms_v1/public');
define('SESSION_NAME', 'fods_lms_session');

date_default_timezone_set('Asia/Kolkata');

if (session_status() === PHP_SESSION_NONE) {
    session_name(SESSION_NAME);
    session_start();
}
