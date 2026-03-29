<?php
/**
 * make_admin.php
 * Jalankan SEKALI di browser: http://localhost/museum/make_admin.php
 * File ini akan membuat akun admin dengan password ter-hash dengan benar.
 * HAPUS file ini setelah dijalankan!
 */
require_once "koneksi.php";

$username = "admin";
$email    = "admin@museumbandung.id";
$password = "admin123";   // ← ganti sesuai keinginan
$role     = "admin";

$hash = password_hash($password, PASSWORD_DEFAULT);

// Hapus dulu jika sudah ada, lalu insert ulang dengan hash benar
mysqli_query($conn, "DELETE FROM users WHERE username='admin'");

$stmt = mysqli_prepare($conn, "INSERT INTO users (username,email,password,role) VALUES (?,?,?,?)");
mysqli_stmt_bind_param($stmt, "ssss", $username, $email, $hash, $role);

if (mysqli_stmt_execute($stmt)) {
    echo "<h2 style='font-family:Arial;color:green'>✅ Akun admin berhasil dibuat!</h2>";
    echo "<p style='font-family:Arial'>Username: <b>$username</b> | Password: <b>$password</b></p>";
    echo "<p style='font-family:Arial;color:red'><b>⚠️ Segera hapus file make_admin.php ini!</b></p>";
    echo "<a href='login.php' style='font-family:Arial'>→ Pergi ke halaman Login</a>";
} else {
    echo "<h2 style='font-family:Arial;color:red'>❌ Gagal: " . mysqli_error($conn) . "</h2>";
}
?>
