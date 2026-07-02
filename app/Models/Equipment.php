<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Model Alat Camping.
 */
class Equipment extends Model
{
    use HasFactory;

    protected $table = 'equipments';

    protected $fillable = [
        'category_id',
        'kode_alat',
        'nama_alat',
        'merek',
        'stok',
        'harga_sewa',
        'lokasi',
        'tanggal_masuk',
        'kondisi',
        'status',
        'deskripsi',
    ];

    protected $casts = [
        'stok' => 'integer',
        'harga_sewa' => 'decimal:2',
        'tanggal_masuk' => 'date',
    ];

    public function category(): BelongsTo
    {
        return $this->belongsTo(Category::class);
    }
}