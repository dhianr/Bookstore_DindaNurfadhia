<?php

namespace Database\Seeders;

use App\Models\Contact;
use Illuminate\Database\Seeder;

class ContactSeeder extends Seeder
{
    public function run(): void
    {
        Contact::create([
            'name' => 'Test User',
            'email' => 'test@example.com',
            'phone' => '081234567890',
            'message' => 'Ini adalah contoh pesan dari customer.',
            'is_read' => false,
        ]);

        Contact::create([
            'name' => 'John Doe',
            'email' => 'john@example.com',
            'phone' => '081298765432',
            'message' => 'Saya ingin bertanya tentang pengiriman buku.',
            'is_read' => false,
        ]);
    }
}
