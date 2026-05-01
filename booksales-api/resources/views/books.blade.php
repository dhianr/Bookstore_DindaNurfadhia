<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>books</title>
</head>
<body>
    <h1>Selamat Datang di Toko Buku </h1>

    @foreach ($books as $item)
    <ul>
        <li>Judul buku: {{ $item['title'] }}</li>
        <li>Deskripsi: {{ $item['description'] }}</li>
        <li>{{ $item['cover_photo'] }}</li>
        <li>Harga: Rp{{ $item['price'] }}</li>
        <li>Stok: {{ $item['stock'] }} tersedia</li>
    </ul>
    @endforeach
</body>
</html>