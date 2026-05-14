<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\AuthorController;
use App\Http\Controllers\BookController;
use App\Http\Controllers\CartController;
use App\Http\Controllers\ContactController;
use App\Http\Controllers\GenreController;
use App\Http\Controllers\TransactionController;
use App\Http\Controllers\UserController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);
Route::post('/logout', [AuthController::class, 'logout'])->middleware('auth:api');
Route::post('/contacts', [ContactController::class, 'store']);


Route::middleware('auth:api')->group(function () {
    Route::apiResource('/transactions', TransactionController::class)->only(['index', 'show', 'store']);
    Route::apiResource('/cart', CartController::class)->only(['index', 'store', 'show', 'update', 'destroy']);
    Route::delete('/cart/clear/all', [CartController::class, 'clear']);
    Route::post('/cart/checkout', [CartController::class, 'checkout']);



    Route::middleware('role:admin')->group(function () {
        Route::apiResource('/transactions', TransactionController::class)->only(['update', 'destroy']);

        Route::apiResource('/books', BookController::class)->only(['store', 'update', 'destroy']);
        Route::apiResource('/genres', GenreController::class)->only(['store', 'update', 'destroy']);
        Route::apiResource('/authors', AuthorController::class)->only(['store', 'update', 'destroy']);
        Route::apiResource('/users', UserController::class)->only(['index', 'destroy']);
        Route::apiResource('/contacts', ContactController::class)->only(['index', 'show', 'destroy', 'markAsRead']);
    });
});

Route::apiResource('/books', BookController::class)->only(['index', 'show']);
Route::apiResource('/genres', GenreController::class)->only(['index', 'show']);
Route::apiResource('/authors', AuthorController::class)->only(['index', 'show']);
