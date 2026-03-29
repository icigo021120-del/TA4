<?php
// Konfigurasi koneksi database MySQL (XAMPP)
$host     = "localhost";
$user     = "root";
$password = "";          // Kosong = default XAMPP
$database = "museum_db";

$conn = mysqli_connect($host, $user, $password, $database);

if (!$conn) {
    die("<p style='color:red;text-align:center;font-family:Arial'>
         ❌ Koneksi database gagal: " . mysqli_connect_error() . "
         <br>Pastikan XAMPP berjalan dan database <b>museum_db</b> sudah dibuat.
         </p>");
}

// Set charset agar karakter Indonesia tampil benar
mysqli_set_charset($conn, "utf8");
?>
