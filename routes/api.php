<?php

use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\CategoryController;
use App\Http\Controllers\Api\DashboardController;
use App\Http\Controllers\Api\EquipmentController;
use App\Http\Controllers\Api\ProfileController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes - GearCamp Admin
|--------------------------------------------------------------------------
|
| REST API untuk aplikasi manajemen inventaris alat camping.
|
*/

// Autentikasi (public)
Route::post('/login', [AuthController::class, 'login']);

// Route terproteksi JWT
Route::middleware('auth:api')->group(function () {
    // Auth & Profil
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/profile', [ProfileController::class, 'show']);
    Route::put('/profile', [ProfileController::class, 'update']);

    // Dashboard
    Route::get('/dashboard', [DashboardController::class, 'index']);

    // Kategori Alat
    Route::apiResource('categories', CategoryController::class);

    // Alat Camping
    Route::apiResource('equipments', EquipmentController::class);
});
