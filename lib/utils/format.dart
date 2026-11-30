const _bulanPendek = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

const _bulanPanjang = [
  'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
  'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
];

const _hariPanjang = [
  'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu',
];

String formatDate(DateTime d) => '${d.day} ${_bulanPendek[d.month - 1]} ${d.year}';

String formatDateLong(DateTime d) => '${d.day} ${namaBulan(d.month)} ${d.year}';

String namaBulan(int month) => _bulanPanjang[month - 1];

String namaBulanPendek(int month) => _bulanPendek[month - 1];

String namaHari(DateTime d) => _hariPanjang[d.weekday - 1];

bool isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
