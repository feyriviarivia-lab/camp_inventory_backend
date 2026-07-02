<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

/**
 * Validasi request kategori alat.
 */
class CategoryRequest extends FormRequest
{
    /**
     * Tentukan apakah user diizinkan mengakses request ini.
     */
    public function authorize(): bool
    {
        return true;
    }

    /**
     * Aturan validasi kategori.
     */
    public function rules(): array
    {
        return [
            'nama_kategori' => ['required', 'string', 'max:255'],
            'deskripsi' => ['nullable', 'string'],
        ];
    }

    /**
     * Pesan validasi custom.
     */
    public function messages(): array
    {
        return [
            'nama_kategori.required' => 'Nama kategori wajib diisi.',
        ];
    }
}
