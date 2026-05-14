<?php
namespace App\Http\Controllers;

use App\Models\User;

class UserController extends Controller{
    public function index()
    {
        $users = User::all();
        return response()->json([
            'success' => true,
            'data' => $users
        ]);
    }

    public function destroy($id)
    {
        $user = User::find($id);
        if ($user && $user->role !== 'admin') {
            $user->delete();
            return response()->json(['success' => true]);
        }
        return response()->json(['success' => false, 'message' => 'Cannot delete admin user'], 403);
    }
}
?>
