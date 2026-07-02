<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Resources\EquipmentResource;
use App\Models\Category;
use App\Models\Equipment;
use Illuminate\Http\JsonResponse;

/**
 * Controller statistik dashboard admin.
 */
class DashboardController extends Controller
{
    /**
     * Ambil statistik dan alat terbaru untuk dashboard.
     */
    public function index(): JsonResponse
    {
        $totalCategories = Category::count();
        $totalEquipments = Equipment::count();
        $availableCount = Equipment::where('status', 'tersedia')->count();
        $damagedCount = Equipment::where('status', 'rusak')->count();
        $maintenanceCount = Equipment::where('status', 'dalam_perawatan')->count();

        $recentEquipments = Equipment::with('category')
            ->orderByDesc('created_at')
            ->limit(5)
            ->get();

        return response()->json([
            'success' => true,
            'data' => [
                'statistics' => [
                    'total_categories' => $totalCategories,
                    'total_equipments' => $totalEquipments,
                    'available_count' => $availableCount,
                    'damaged_count' => $damagedCount,
                    'maintenance_count' => $maintenanceCount,
                ],
                'recent_equipments' => EquipmentResource::collection($recentEquipments),
            ],
        ]);
    }
}
