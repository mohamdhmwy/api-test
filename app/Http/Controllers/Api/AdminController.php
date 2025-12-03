<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;

class AdminController extends Controller
{


    public function register(Request $request)
    {

        // validate request
        $validatedData = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email',
            'password' => 'required|min:8|confirmed:confirm-password|regex:/^(?=.*[A-Z])(?=.*[0-9])/',
            'confirm-password' => 'required|same:password'
        ]);
        $user = User::where('email', $validatedData['email'])->first();
        if ($user) {
            return response()->json([
                'status' => false,
                'message' => 'the email is already registered',
            ], 401);
        } else {

            // create admin user
            $user = User::create([
                'name' => $validatedData['name'],
                'email' => $validatedData['email'],
                'password' => Hash::make($validatedData['password']),
            ]);

            // Assign admin role to the user
            $user->assignRole('admin');



            // Registration logic for admin users
            return response()->json([
                'status' => true,
                'message' => 'Admin registered successfully',
                'data' => $user->createToken('email')->plainTextToken
            ]);
        }
    } // End Method



    public function login(Request $request)
    {
        // validate request
        $validatedData = $request->validate([
            'email' => 'required|email',
            'password' => 'required'
        ]);

        // check if the request method is POST
        if ($request->isMethod('post')) {

            $user = User::where('email', $validatedData['email'])->first();

            // check [email , admin role , password]
            if ($user) {
                if ($user->hasRole('admin')) {
                    if (Hash::check($validatedData['password'], $user->password)) {
                        return response()->json([
                            'status' => true,
                            'message' => 'Admin logged in successfully',
                            'data' => $user->createToken('email')->plainTextToken
                        ]);
                    } else {
                        return response()->json([
                            'status' => false,
                            'message' => 'the password is incorrect',
                        ], 401);
                    }
                } else {
                    return response()->json([
                        'status' => false,
                        'message' => 'the user is not an admin',
                    ], 401);
                }
            } else {
                return response()->json([
                    'status' => false,
                    'message' => 'the email is not registered',
                ], 401);
            }
        } else {
            return response()->json([
                'status' => false,
                'message' => 'Invalid request method',
            ], 405);
        }
    } // End Method


    public function users_list_view()
    {
        $user = User::role('user')->get();

        return response()->json([
            'status' => true,
            'message' => 'Users list',
            'data' => $user
        ]);
    } // End Method

    public function users_list_update(Request $request)
    {
        // validate request
        $validatedData = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email',
            'password' => 'required|min:8|confirmed:confirm-password|regex:/^(?=.*[A-Z])(?=.*[0-9])/',
            'confirm-password' => 'required|same:password'
        ]);
        $user = User::find($request->user_id);
        // check if user exists and has 'user' role
        if ($user || $user->hasRole('user')) {
            $user->update([
                'name' => $validatedData['name'],
                'email' => $validatedData['email'],
                'password' => Hash::make($validatedData['password']),
            ]);
            return response()->json([
                'status' => true,
                'message' => 'User updated successfully',
                'data' => $user
            ]);
        } else {
            return response()->json([
                'status' => false,
                'message' => 'User not found',
            ], 404);
        }
    } // End Method

    public function users_list_delete(Request $request)
    {
        $user = User::find($request->user_id);
        if (!$user || !$user->hasRole('user')) {
            return response()->json([
                'status' => false,
                'message' => 'User not found',
            ], 404);
        } else {
            $user->delete();
            return response()->json([
                'status' => true,
                'message' => 'User deleted successfully',
            ]);
        }
    } // End Method
}
