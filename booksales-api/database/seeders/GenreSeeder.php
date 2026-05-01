<?php

namespace Database\Seeders;

use App\Models\Genre;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class GenreSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Genre::create([
            'name' => 'Action',
            'description' => 'Genre yang menekankan pada adegan aksi, pertempuran, dan kecepatan.'
        ]);

        Genre::create([
            'name' => 'Romance',
            'description' => 'Genre yang menekankan pada hubungan romantis dan cinta.'
        ]);

        Genre::create([
            'name' => 'Fantasi',
            'description' => 'Genre yang mengeksplorasi imajinasi dan dunia yang tidak nyata'
        ]);

        Genre::create([
            'name' => 'Fiksi',
            'description' => 'Genre yang mengeksplorasi imajinasi dan dunia yang tidak nyata'
        ]);

        Genre::create([
            'name' => 'Mistery',
            'description' => 'Genre yang memecahkan suatu teka teki melalui petunjuk'
        ]);

        Genre::create([
            'name' => 'Komedi',
            'description' => 'Genre yang mengutamakan humor untuk menghibur penonton,'
        ]);
    }
}
