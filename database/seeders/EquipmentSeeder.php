<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Equipment;

class EquipmentSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $equipments = [

            [
                'category_id' => 1,
                'kode_alat' => 'ALT001',
                'nama_alat' => 'Tenda Dome 4 Orang',
                'merek' => 'Eiger',
                'stok' => 8,
                'harga_sewa' => 80000,
                'lokasi' => 'Rak A1',
                'tanggal_masuk' => now(),
                'kondisi' => 'Baik',
                'status' => 'tersedia',
                'deskripsi' => 'Tenda kapasitas 4 orang',
            ],

            [
                'category_id' => 2,
                'kode_alat' => 'ALT002',
                'nama_alat' => 'Sleeping Bag Polar',
                'merek' => 'Naturehike',
                'stok' => 15,
                'harga_sewa' => 25000,
                'lokasi' => 'Rak A2',
                'tanggal_masuk' => now(),
                'kondisi' => 'Baik',
                'status' => 'tersedia',
                'deskripsi' => 'Sleeping bag hangat',
            ],

            [
                'category_id' => 3,
                'kode_alat' => 'ALT003',
                'nama_alat' => 'Carrier 60L',
                'merek' => 'Consina',
                'stok' => 10,
                'harga_sewa' => 50000,
                'lokasi' => 'Rak B1',
                'tanggal_masuk' => now(),
                'kondisi' => 'Baik',
                'status' => 'tersedia',
                'deskripsi' => 'Carrier kapasitas 60 Liter',
            ],

            [
                'category_id' => 4,
                'kode_alat' => 'ALT004',
                'nama_alat' => 'Matras Lipat',
                'merek' => 'Eiger',
                'stok' => 20,
                'harga_sewa' => 15000,
                'lokasi' => 'Rak B2',
                'tanggal_masuk' => now(),
                'kondisi' => 'Baik',
                'status' => 'tersedia',
                'deskripsi' => 'Matras camping',
            ],

            [
                'category_id' => 5,
                'kode_alat' => 'ALT005',
                'nama_alat' => 'Kompor Portable',
                'merek' => 'Kovea',
                'stok' => 7,
                'harga_sewa' => 35000,
                'lokasi' => 'Rak C1',
                'tanggal_masuk' => now(),
                'kondisi' => 'Baik',
                'status' => 'tersedia',
                'deskripsi' => 'Kompor camping portable',
            ],

            [
                'category_id' => 6,
                'kode_alat' => 'ALT006',
                'nama_alat' => 'Nesting Aluminium',
                'merek' => 'Naturehike',
                'stok' => 12,
                'harga_sewa' => 20000,
                'lokasi' => 'Rak C2',
                'tanggal_masuk' => now(),
                'kondisi' => 'Baik',
                'status' => 'tersedia',
                'deskripsi' => 'Peralatan masak camping',
            ],

            [
                'category_id' => 7,
                'kode_alat' => 'ALT007',
                'nama_alat' => 'Headlamp LED',
                'merek' => 'Black Diamond',
                'stok' => 18,
                'harga_sewa' => 10000,
                'lokasi' => 'Rak D1',
                'tanggal_masuk' => now(),
                'kondisi' => 'Baik',
                'status' => 'tersedia',
                'deskripsi' => 'Lampu kepala LED',
            ],

            [
                'category_id' => 8,
                'kode_alat' => 'ALT008',
                'nama_alat' => 'Tongkat Trekking',
                'merek' => 'Eiger',
                'stok' => 10,
                'harga_sewa' => 15000,
                'lokasi' => 'Rak D2',
                'tanggal_masuk' => now(),
                'kondisi' => 'Baik',
                'status' => 'tersedia',
                'deskripsi' => 'Tongkat hiking aluminium',
            ],

        ];

        foreach ($equipments as $equipment) {
            Equipment::create($equipment);
        }
    }
}