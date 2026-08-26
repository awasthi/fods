<?php
declare(strict_types=1);

class AuthController extends Controller
{
    public function showLogin(): void
    {
        if (Auth::check()) {
            $this->redirect(Auth::role() === 'ADMIN' ? 'admin/dashboard' : 'student/dashboard');
        }

        $this->view('auth/login', [
            'pageTitle' => 'Login',
            'error' => $_SESSION['flash_error'] ?? null
        ]);

        unset($_SESSION['flash_error']);
    }

    public function login(): void
    {
        $email = trim($_POST['email'] ?? '');
        $password = $_POST['password'] ?? '';

        if ($email === '' || $password === '') {
            $_SESSION['flash_error'] = 'Email and password are required.';
            $this->redirect('login');
        }

        $userModel = new User();
        $user = $userModel->findByEmail($email);

        if (
            !$user ||
            !(bool) $user['is_active'] ||
            !password_verify($password, $user['password_hash'])
        ) {
            $_SESSION['flash_error'] = 'Invalid email or password.';
            $this->redirect('login');
        }

        Auth::login($user);
        $userModel->updateLastLogin((int) $user['id']);

        if ($user['role_code'] === 'ADMIN') {
            $this->redirect('admin/dashboard');
        }

        $this->redirect('student/dashboard');
    }

    public function logout(): void
    {
        Auth::logout();
        $this->redirect('login');
    }
}
