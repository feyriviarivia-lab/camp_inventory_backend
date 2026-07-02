<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;

/**
 * Seeder untuk membuat akun admin default.
 * Tidak ada data dummy kategori/alat - hanya admin login.
 */
class DatabaseSeeder extends Seeder
{
    /**
     * Jalankan database seeders.
     */
    public function run(): void
    {
        User::updateOrCreate(
            ['email' => 'admin@gearcamp.com'],
            [
                'name' => 'Admin GearCamp',
                'phone' => '081234567890',
                'password' => 'password123',
            ]
        );
    }
}
