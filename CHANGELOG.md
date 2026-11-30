video : https://youtu.be/8PDIA4MQFFw

# Changelog

## gate-1

- **Satu alur utama utuh.** Pengguna menambah tugas lewat form, tugas muncul di kalender (titik pada tanggalnya) dan di daftar tanggal itu, lalu bisa dicentang selesai, dibuka detailnya, atau dihapus. Data tersimpan di perangkat.
- **Navigasi antar layar.** Tiga layar: beranda (kalender dan daftar tugas), form tambah tugas, dan detail tugas. Navigasi memakai `Navigator.push` dan `Navigator.pop`; form dan detail mengembalikan hasilnya ke beranda lewat nilai `pop`.
- **Tampilan terpisah dari data.** `TaskRepository` (`ChangeNotifier`) memegang daftar tugas dan penyimpanannya lewat `TaskStorage`. Layar hanya membaca dan memanggil `add`, `toggle`, `remove`; state di layar beranda tinggal tanggal terpilih.
- **Bertahan di tiga konfigurasi layar.** Lebar di bawah 720 memakai satu kolom (maksimal 560); lebar 720 ke atas memakai dua kolom, kalender di kiri dan tugas di kanan. Form dan detail dibatasi lebarnya dan bisa di-scroll. Angka tanggal memakai `FittedBox` dan header kalender memakai `Wrap` agar tahan skala teks besar.
