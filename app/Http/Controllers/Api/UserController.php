<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class UserController extends Controller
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

            // create user
            $user = User::create([
                'name' => $validatedData['name'],
                'email' => $validatedData['email'],
                'password' => Hash::make($validatedData['password']),
            ]);

            // Assign user role
            $user->assignRole('user');



            // Registration logic for admin users
            return response()->json([
                'status' => true,
                'message' => 'User registered successfully',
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

            // check [email , user role , password]
            if ($user) {
                if ($user->hasRole('user')) {
                    if (Hash::check($validatedData['password'], $user->password)) {
                        return response()->json([
                            'status' => true,
                            'message' => 'User logged in successfully',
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
                        'message' => 'cannot login for this account',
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
}
