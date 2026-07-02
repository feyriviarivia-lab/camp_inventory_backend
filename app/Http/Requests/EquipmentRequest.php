<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

/**
 * Validasi request alat camping.
 */
class EquipmentRequest extends FormRequest
{
    /**
     * Tentukan apakah user diizinkan mengakses request ini.
     */
    public function authorize(): bool
    {
        return true;
    }

    /**
     * Aturan validasi alat camping.
     */
    public function rules(): array
    {
        $equipmentId = $this->route('equipment')?->id ?? $this->route('id');

        return [
            'category_id' => ['required', 'exists:categories,id'],
            'kode_alat' => [
                'required',
                'string',
                'max:50',
                Rule::unique('equipments', 'kode_alat')->ignore($equipmentId),
            ],
            'nama_alat' => ['required', 'string', 'max:255'],
            'merek' => ['nullable', 'string', 'max:255'],
            'stok' => ['required', 'integer', 'min:0'],
            'harga_sewa' => ['required', 'numeric', 'min:0'],
            'lokasi' => ['nullable', 'string', 'max:255'],
            'tanggal_masuk' => ['nullable', 'date'],
            'kondisi' => ['nullable', 'string', 'max:255'],
            'status' => ['required', Rule::in(['tersedia', 'rusak', 'dalam_perawatan'])],
            'deskripsi' => ['nullable', 'string'],
        ];
    }

    /**
     * Pesan validasi custom.
     */
    public function messages(): array
    {
        return [
            'category_id.required' => 'Kategori wajib dipilih.',
            'category_id.exists' => 'Kategori tidak ditemukan.',
            'kode_alat.required' => 'Kode alat wajib diisi.',
            'kode_alat.unique' => 'Kode alat sudah digunakan.',
            'nama_alat.required' => 'Nama alat wajib diisi.',
            'stok.required' => 'Stok wajib diisi.',
            'stok.integer' => 'Stok harus berupa angka.',
            'harga_sewa.required' => 'Harga sewa wajib diisi.',
            'harga_sewa.numeric' => 'Harga sewa harus berupa angka.',
            'status.required' => 'Status wajib dipilih.',
        ];
    }
}
