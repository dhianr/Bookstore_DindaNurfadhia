<?php

namespace Database\Seeders;

use App\Models\Author;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class AuthorSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Author::create([
            'name' => 'Leila S. Chudori',
            'photo' => 'leila.jpg',
            'bio'=> 'Seorang sastrawan dan jurnalis paling berpengaruh di Indonesia. Ia dikenal karena kemampuannya merajut fakta sejarah yang kelam ke dalam narasi fiksi yang emosional dan mendalam.',
        ]);

        Author::create([
            'name' => 'Pramoedya Ananta Toer',
            'photo' => 'pram.jpg',
            'bio'=> 'sastrawan Indonesia yang paling berpengaruh di Asia, Ia dikenal karena karya-karyanya yang mendalam mengenai sejarah kolonial, perjuangan kemerdekaan, dan kritik terhadap otoritarianisme.',
        ]);

        Author::create([
            'name' => 'Fyodor Dostoevsky ',
            'photo' => 'fyodor.jpg',
            'bio'=> 'Sastrawan terkenal asal Rusia yang karyanya mengeksplorasi kedalaman psikologi manusia, iman, dan eksistensialisme. ia sering menulis tentang penderitaan manusia di bawah tekanan sistem politik dan sosial.',
        ]);

        Author::create([
            'name' => 'Edgar Allan Poe',
            'photo' => 'poe.jpg',
            'bio'=> 'penulis, penyair, dan kritikus sastra Amerika yang dikenal dengan genre cerita detektif ',
        ]);

         Author::create([
            'name' => 'Tere Liye',
            'photo' => 'tere.jpg',
            'bio'=> 'Ia adalah salah satu penulis paling produktif dan populer saat ini dengan gaya bahasa yang sederhana namun sangat imajinatif. ',
        ]);
    }
}
