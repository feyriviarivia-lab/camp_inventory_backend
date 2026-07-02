<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

/**
 * Model Kategori Alat Camping.
 */
class Category extends Model
{
    use HasFactory;

    /**
     * Kolom yang dapat diisi mass assignment.
     */
    protected $fillable = [
        'nama_kategori',
        'deskripsi',
    ];

    /**
     * Relasi: satu kategori memiliki banyak alat.
     */
    public function equipments(): HasMany
    {
        return $this->hasMany(Equipment::class);
    }
}
