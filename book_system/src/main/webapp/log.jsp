<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>PageTurn — Sign In</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;0,900;1,400&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet"/>
  <style>
    :root {
      --bg: #f5f0e8;
      --paper: #fffdf7;
      --ink: #1a1208;
      --muted: #7a6a52;
      --accent: #c0392b;
      --accent2: #e8a020;
      --border: #d9cfc0;
      --row-alt: #faf6ee;
      --shadow: 0 4px 24px rgba(26,18,8,0.10);
    }
 
    * { margin: 0; padding: 0; box-sizing: border-box; }
 
    body {
      background: var(--bg);
      font-family: 'DM Sans', sans-serif;
      color: var(--ink);
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }
 
    /* ── Header ── */
    header {
      background: var(--ink);
      color: var(--bg);
      padding: 0 48px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      height: 72px;
      position: sticky;
      top: 0;
      z-index: 100;
      box-shadow: 0 2px 16px rgba(0,0,0,0.25);
    }
    .logo {
      font-family: 'Playfair Display', serif;
      font-size: 1.7rem;
      font-weight: 900;
      letter-spacing: -0.5px;
      display: flex;
      align-items: center;
      gap: 10px;
      text-decoration: none;
      color: var(--bg);
    }
    .logo span { color: var(--accent2); }
    .header-right {
      font-size: 0.85rem;
      font-weight: 500;
      color: #c0b49a;
    }
    .header-right a {
      color: var(--accent2);
      text-decoration: none;
      font-weight: 500;
      transition: opacity 0.2s;
    }
    .header-right a:hover { opacity: 0.75; }
 
    /* ── Page layout ── */
    .page-body {
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 48px 24px;
      position: relative;
      overflow: hidden;
    }
    .page-body::before {
      content: '📚';
      position: fixed;
      right: -20px;
      bottom: 40px;
      font-size: 14rem;
      opacity: 0.05;
      pointer-events: none;
    }
    .page-body::after {
      content: '📖';
      position: fixed;
      left: -20px;
      top: 100px;
      font-size: 12rem;
      opacity: 0.05;
      pointer-events: none;
    }
 
    /* ── Card ── */
    .login-card {
      background: var(--paper);
      border: 1.5px solid var(--border);
      border-radius: 12px;
      box-shadow: var(--shadow);
      width: 100%;
      max-width: 440px;
      padding: 48px 44px;
      animation: fadeIn 0.35s ease;
      position: relative;
    }
    @keyframes fadeIn { from { opacity:0; transform:translateY(12px); } to { opacity:1; transform:translateY(0); } }
 
    .card-eyebrow {
      font-size: 0.72rem;
      font-weight: 500;
      text-transform: uppercase;
      letter-spacing: 1.4px;
      color: var(--muted);
      margin-bottom: 8px;
    }
    .card-title {
      font-family: 'Playfair Display', serif;
      font-size: 2rem;
      font-weight: 900;
      line-height: 1.15;
      color: var(--ink);
      margin-bottom: 6px;
    }
    .card-title em {
      font-style: italic;
      color: var(--accent2);
    }
    .card-sub {
      font-size: 0.88rem;
      color: var(--muted);
      margin-bottom: 36px;
      line-height: 1.5;
    }
 
    /* ── Form ── */
    .form-group {
      margin-bottom: 20px;
    }
    .form-label {
      display: block;
      font-size: 0.78rem;
      font-weight: 500;
      text-transform: uppercase;
      letter-spacing: 0.9px;
      color: var(--muted);
      margin-bottom: 8px;
    }
    .form-input {
      width: 100%;
      background: var(--bg);
      border: 1.5px solid var(--border);
      border-radius: 6px;
      padding: 11px 16px;
      font-family: 'DM Sans', sans-serif;
      font-size: 0.92rem;
      color: var(--ink);
      outline: none;
      transition: border-color 0.2s, box-shadow 0.2s;
    }
    .form-input::placeholder { color: #b0a090; }
    .form-input:focus {
      border-color: var(--accent2);
      box-shadow: 0 0 0 3px rgba(232,160,32,0.15);
    }
 
    /* ── Password wrapper ── */
    .input-wrapper {
      position: relative;
    }
    .input-wrapper .form-input {
      padding-right: 44px;
    }
    .toggle-pw {
      position: absolute;
      right: 14px;
      top: 50%;
      transform: translateY(-50%);
      background: none;
      border: none;
      cursor: pointer;
      font-size: 1rem;
      color: var(--muted);
      padding: 2px;
      line-height: 1;
      transition: color 0.2s;
    }
    .toggle-pw:hover { color: var(--ink); }
 
    /* ── Row (remember + forgot) ── */
    .form-row {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 28px;
      margin-top: -4px;
    }
    .remember {
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 0.83rem;
      color: var(--muted);
      cursor: pointer;
    }
    .remember input[type="checkbox"] {
      accent-color: var(--accent);
      width: 15px;
      height: 15px;
      cursor: pointer;
    }
    .forgot-link {
      font-size: 0.83rem;
      color: var(--accent);
      text-decoration: none;
      font-weight: 500;
      transition: opacity 0.2s;
    }
    .forgot-link:hover { opacity: 0.75; }
 
    /* ── Submit btn ── */
    .submit-btn {
      width: 100%;
      background: var(--ink);
      color: var(--bg);
      border: none;
      padding: 13px 20px;
      border-radius: 6px;
      font-family: 'DM Sans', sans-serif;
      font-size: 0.95rem;
      font-weight: 500;
      cursor: pointer;
      transition: background 0.2s, transform 0.1s;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }
    .submit-btn:hover { background: var(--accent); transform: translateY(-1px); }
    .submit-btn:active { transform: translateY(0); }
 
    /* ── Divider ── */
    .divider {
      display: flex;
      align-items: center;
      gap: 14px;
      margin: 24px 0;
      color: var(--border);
      font-size: 0.8rem;
    }
    .divider::before,
    .divider::after {
      content: '';
      flex: 1;
      height: 1px;
      background: var(--border);
    }
    .divider span { color: var(--muted); white-space: nowrap; }
 
    /* ── Social btn ── */
    .social-btn {
      width: 100%;
      background: var(--paper);
      color: var(--ink);
      border: 1.5px solid var(--border);
      padding: 11px 20px;
      border-radius: 6px;
      font-family: 'DM Sans', sans-serif;
      font-size: 0.9rem;
      font-weight: 500;
      cursor: pointer;
      transition: background 0.2s, border-color 0.2s;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      margin-bottom: 10px;
      text-decoration: none;
    }
    .social-btn:hover { background: var(--row-alt); border-color: #b0a090; }
 
    /* ── Footer link ── */
    .card-footer {
      text-align: center;
      margin-top: 28px;
      font-size: 0.85rem;
      color: var(--muted);
      padding-top: 24px;
      border-top: 1px solid var(--border);
    }
    .card-footer a {
      color: var(--accent);
      text-decoration: none;
      font-weight: 500;
    }
    .card-footer a:hover { text-decoration: underline; }
 
    /* ── Error state ── */
    .error-msg {
      background: #fdedec;
      border: 1.5px solid #e5b8b5;
      border-radius: 6px;
      color: var(--accent);
      font-size: 0.83rem;
      padding: 10px 14px;
      margin-bottom: 20px;
      display: none;
      align-items: center;
      gap: 8px;
    }
    .error-msg.show { display: flex; }
 
    /* ── Toast ── */
    .toast {
      position: fixed;
      bottom: 32px;
      right: 32px;
      background: var(--ink);
      color: var(--bg);
      padding: 14px 24px;
      border-radius: 8px;
      font-size: 0.9rem;
      font-weight: 500;
      box-shadow: 0 8px 32px rgba(0,0,0,0.28);
      transform: translateY(80px);
      opacity: 0;
      transition: all 0.3s cubic-bezier(.4,0,.2,1);
      z-index: 999;
    }
    .toast.show { transform: translateY(0); opacity: 1; }
    .toast strong { color: var(--accent2); }
  </style>
</head>
<body>
 
<!-- Header -->
<header>
  <a class="logo" href="#">📖 Page<span>Turn</span></a>
  <div class="header-right">
    Don't have an account? <a href="#">Sign up free</a>
  </div>
</header>
 
<!-- Page Body -->
<div class="page-body">
  <div class="login-card">
 
    <p class="card-eyebrow">Welcome back</p>
    <h1 class="card-title">Sign in to<br><em>PageTurn</em></h1>
    <p class="card-sub">Access your orders, wishlist, and reading history.</p>
 
    <!-- Error -->
    <form action="sign_in" method="post">
	    <div class="error-msg" id="errorMsg">
	      ⚠️ <span id="errorText">Invalid email or password.</span>
	    </div>
	 
	    <!-- Email -->
	    <div class="form-group">
	      <label class="form-label" for="email">Email address</label>
	      <input class="form-input" type="email" name="email_id" id="email" placeholder="you@example.com" autocomplete="email"/>
	    </div>
	 
	    <!-- Password -->
	    <div class="form-group">
	      <label class="form-label" for="password">Password</label>
	      <div class="input-wrapper">
	        <input class="form-input" type="password" name="pass" id="password" placeholder="Enter your password" autocomplete="current-password"/>
	        <button class="toggle-pw" onclick="togglePassword()" id="toggleBtn" type="button" title="Show/hide password">👁️</button>
	      </div>
	    </div>
	 
	    <!-- Remember + Forgot -->
	    <div class="form-row">
	      <a class="forgot-link" href="#">Forgot password?</a>
	    </div>
	 
	    <!-- Submit -->
	    <button class="submit-btn" onclick="handleLogin()">
	      Sign In →
	    </button>
 	</form>
    <!-- Divider -->
    <div class="divider"><span>or continue with</span></div>
 
    <!-- Social -->
    <a class="social-btn" href="#">
      <svg width="18" height="18" viewBox="0 0 18 18" fill="none" xmlns="http://www.w3.org/2000/svg">
        <path d="M17.64 9.2c0-.637-.057-1.251-.164-1.84H9v3.481h4.844a4.14 4.14 0 01-1.796 2.716v2.258h2.908c1.702-1.567 2.684-3.874 2.684-6.615z" fill="#4285F4"/>
        <path d="M9 18c2.43 0 4.467-.806 5.956-2.185l-2.908-2.258c-.806.54-1.837.86-3.048.86-2.344 0-4.328-1.584-5.036-3.711H.957v2.332A8.997 8.997 0 009 18z" fill="#34A853"/>
        <path d="M3.964 10.706A5.41 5.41 0 013.682 9c0-.593.102-1.17.282-1.706V4.962H.957A8.996 8.996 0 000 9c0 1.452.348 2.827.957 4.038l3.007-2.332z" fill="#FBBC05"/>
        <path d="M9 3.58c1.321 0 2.508.454 3.44 1.345l2.582-2.58C13.463.891 11.426 0 9 0A8.997 8.997 0 00.957 4.962L3.964 7.294C4.672 5.163 6.656 3.58 9 3.58z" fill="#EA4335"/>
      </svg>
      Continue with Google
    </a>
 
    <!-- Footer -->
    <div class="card-footer">
      New to PageTurn? <a href="#">Create a free account</a>
    </div>
 
  </div>
</div>
 
<!-- Toast -->
<div class="toast" id="toast"></div>
 
<script>
  function togglePassword() {
    const input = document.getElementById('password');
    const btn = document.getElementById('toggleBtn');
    if (input.type === 'password') {
      input.type = 'text';
      btn.textContent = '🙈';
    } else {
      input.type = 'password';
      btn.textContent = '👁️';
    }
  }
 
  function handleLogin() {
    const email = document.getElementById('email').value.trim();
    const password = document.getElementById('password').value;
    const errorMsg = document.getElementById('errorMsg');
    const errorText = document.getElementById('errorText');
 
    // Basic validation
    if (!email) {
      showError('Please enter your email address.');
      document.getElementById('email').focus();
      return;
    }
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
      showError('Please enter a valid email address.');
      document.getElementById('email').focus();
      return;
    }
    if (!password) {
      showError('Please enter your password.');
      document.getElementById('password').focus();
      return;
    }
    if (password.length < 6) {
      showError('Password must be at least 6 characters.');
      document.getElementById('password').focus();
      return;
    }
 
    // Hide error, show success toast
    errorMsg.classList.remove('show');
    showToast('🎉 <strong>Welcome back!</strong> Signing you in…');
  }
 
  function showError(msg) {
    const errorMsg = document.getElementById('errorMsg');
    document.getElementById('errorText').textContent = msg;
    errorMsg.classList.add('show');
  }
 
  let toastTimer;
  function showToast(msg) {
    const t = document.getElementById('toast');
    t.innerHTML = msg;
    t.classList.add('show');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => t.classList.remove('show'), 2800);
  }
 
  // Allow Enter key to submit
  document.addEventListener('keydown', function(e) {
    if (e.key === 'Enter') handleLogin();
  });
</script>
</body>
</html>