Daily Reminder

Aplikasi Flutter untuk mencatat tugas harian. Pengguna bisa menambah tugas dengan judul, deskripsi, tenggat, dan level (rendah, sedang, tinggi), melihat tugas per tanggal lewat kalender (tanggal yang punya tugas diberi titik), menandai tugas selesai atau belum, serta melihat detail dan menghapus tugas. Data tersimpan di perangkat, jadi tidak hilang saat aplikasi ditutup. Tata letak menyesuaikan lebar layar: satu kolom di ponsel potret, dua kolom di layar lebar atau landscape.

Struktur
lib/data/ — TaskRepository : daftar tugas, TaskStorage menyimpan di perangkat
lib/screens/ — tiga layar: beranda, form tambah tugas, detail tugas
lib/widgets/ — widget (TaskCard, TaskCalendar, PriorityChip, DayTaskList)
lib/theme/ — warna dan gaya tampilan di satu tempat

Bug yang sempat membuat saya mentok

Kalender awalnya tampil dalam bahasa Inggris (nama bulan dan hari).saat menjalankan aplikasi di emulator, lalu mencoba mengubahnya tetapi tampilan tidak berubah.

Penyebabnya: paket kalender memakai bahasa Inggris sebagai bawaan, dan bahasa Indonesia butuh pengaturan locale tambahan. Solusinya, saya membuat kalender sendiri (TaskCalendar) yang nama bulan dan harinya saya tulis dalam bahasa Indonesia.