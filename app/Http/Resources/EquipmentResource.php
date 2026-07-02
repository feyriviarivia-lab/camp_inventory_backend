<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * API Resource untuk data Alat Camping.
 */
class EquipmentResource extends JsonResource
{
    /**
     * Transform resource menjadi array.
     */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'category_id' => $this->category_id,
            'kode_alat' => $this->kode_alat,
            'nama_alat' => $this->nama_alat,
            'merek' => $this->merek,
            'stok' => $this->stok,
            'harga_sewa' => (float) $this->harga_sewa,
            'lokasi' => $this->lokasi,
            'tanggal_masuk' => $this->tanggal_masuk?->format('Y-m-d'),
            'kondisi' => $this->kondisi,
            'status' => $this->status,
            'deskripsi' => $this->deskripsi,
            'category' => new CategoryResource($this->whenLoaded('category')),
            'created_at' => $this->created_at?->toISOString(),
            'updated_at' => $this->updated_at?->toISOString(),
        ];
    }
}
