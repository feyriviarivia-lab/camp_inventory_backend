<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\EquipmentRequest;
use App\Http\Resources\EquipmentResource;
use App\Models\Equipment;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/**
 * Controller CRUD alat camping.
 */
class EquipmentController extends Controller
{
    /**
     * Daftar semua alat dengan opsi pencarian.
     */
    public function index(Request $request): JsonResponse
    {
        $query = Equipment::query()->with('category');

        if ($search = $request->query('search')) {
            $query->where(function ($q) use ($search) {
                $q->where('nama_alat', 'like', "%{$search}%")
                    ->orWhere('kode_alat', 'like', "%{$search}%")
                    ->orWhere('merek', 'like', "%{$search}%")
                    ->orWhereHas('category', function ($cat) use ($search) {
                        $cat->where('nama_kategori', 'like', "%{$search}%");
                    });
            });
        }

        if ($status = $request->query('status')) {
            $query->where('status', $status);
        }

        if ($categoryId = $request->query('category_id')) {
            $query->where('category_id', $categoryId);
        }

        $equipments = $query->orderByDesc('created_at')->get();

        return response()->json([
            'success' => true,
            'data' => EquipmentResource::collection($equipments),
        ]);
    }

    /**
     * Simpan alat camping baru.
     */
    public function store(EquipmentRequest $request): JsonResponse
    {
        $equipment = Equipment::create($request->validated());
        $equipment->load('category');

        return response()->json([
            'success' => true,
            'message' => 'Alat berhasil ditambahkan.',
            'data' => new EquipmentResource($equipment),
        ], 201);
    }

    /**
     * Detail alat camping berdasarkan ID.
     */
    public function show(Equipment $equipment): JsonResponse
    {
        $equipment->load('category');

        return response()->json([
            'success' => true,
            'data' => new EquipmentResource($equipment),
        ]);
    }

    /**
     * Update alat camping berdasarkan ID.
     */
    public function update(EquipmentRequest $request, Equipment $equipment): JsonResponse
    {
        $equipment->update($request->validated());
        $equipment->load('category');

        return response()->json([
            'success' => true,
            'message' => 'Alat berhasil diperbarui.',
            'data' => new EquipmentResource($equipment->fresh(['category'])),
        ]);
    }

    /**
     * Hapus alat camping berdasarkan ID.
     */
    public function destroy(Equipment $equipment): JsonResponse
    {
        $equipment->delete();

        return response()->json([
            'success' => true,
            'message' => 'Alat berhasil dihapus.',
        ]);
    }
}
