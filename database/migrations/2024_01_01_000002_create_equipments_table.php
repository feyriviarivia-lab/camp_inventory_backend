<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/**
 * Migration untuk tabel alat camping.
 */
return new class extends Migration
{
    /**
     * Jalankan migration.
     */
    public function up(): void
    {
        Schema::create('equipments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('category_id')->constrained('categories')->cascadeOnDelete();
            $table->string('kode_alat')->unique();
            $table->string('nama_alat');
            $table->string('merek')->nullable();
            $table->integer('stok')->default(0);
            $table->decimal('harga_sewa', 12, 2)->default(0);
            $table->string('lokasi')->nullable();
            $table->date('tanggal_masuk')->nullable();
            $table->string('kondisi')->nullable();
            $table->enum('status', ['tersedia', 'rusak', 'dalam_perawatan'])->default('tersedia');
            $table->text('deskripsi')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Rollback migration.
     */
    public function down(): void
    {
        Schema::dropIfExists('equipments');
    }
};
