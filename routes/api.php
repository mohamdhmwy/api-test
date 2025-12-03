<?php

use App\Http\Controllers\Api\AdminController;
use App\Http\Controllers\Api\UserController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::controller(AdminController::class)->group(function () {

    Route::post('register-admin', 'register');
    Route::post('login-admin', 'login');
    Route::get('users-list-view', 'users_list_view');
    Route::post('users-list-update/{user_id}', 'users_list_update');
    Route::post('users-list-delete/{user_id}', 'users_list_delete');

});
Route::controller(UserController::class)->group(function () {

    Route::post('register-user', 'register');
    Route::post('login-user', 'login');
});
