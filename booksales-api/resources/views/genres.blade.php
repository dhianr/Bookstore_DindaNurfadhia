<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>genres</title>
</head>
<body>
    <h1>List Genre buku</h1>

    @foreach ($genres as $genre)
    <ul>
        <li>Nama Genre: {{ $genre['name'] }}</li>
        <li>Deskripsi Genre: {{ $genre['description'] }}</li>
    </ul>
    @endforeach
</body>
</html>