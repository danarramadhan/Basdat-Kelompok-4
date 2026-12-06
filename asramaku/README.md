# AsramaKu (PHP native + MySQL)

1. Salin folder ini ke `C:\xampp\htdocs\asramaku`, lalu jalankan Apache dan MySQL di XAMPP.
2. Import `database/data_awal_asramaku.sql` ke database yang tabelnya sudah dibuat (atau import skema + data hasil export Anda).
3. Cocokkan nama database/user/password di `config/database.php`.
4. Buat akun: `C:\xampp\php\php.exe seed.php PASSWORD_ADMIN` (min. 8 karakter).
5. Buka http://localhost/asramaku/ . Admin: `admin` + password tadi. Penghuni: ID Insan + tanggal lahir DDMMYYYY.
6. Untuk keamanan, hapus `seed.php` setelah dipakai.
