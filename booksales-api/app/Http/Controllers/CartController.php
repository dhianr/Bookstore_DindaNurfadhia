<?php

namespace App\Http\Controllers;

use App\Models\Cart;
use App\Models\CartItem;
use App\Models\Book;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;

class CartController extends Controller
{
    // Get cart for current user
    public function index()
    {
        $user = Auth::user();
        $cart = Cart::where('user_id', $user->id)->with('items.book')->first();

        if (!$cart) {
            return response()->json([
                'success' => true,
                'data' => ['items' => [], 'total' => 0]
            ]);
        }

        $total = collect($cart->items)->sum(function ($item) {
            return $item->price * $item->quantity;
        });

        return response()->json([
            'success' => true,
            'data' => [
                'id' => $cart->id,
                'items' => $cart->items,
                'total' => $total
            ]
        ]);
    }

    // show cart
    public function show($id)
    {
        $cartItem = CartItem::with('book')->find($id);

        if (!$cartItem) {
            return response()->json([
                'success' => false,
                'message' => 'Item not found'
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $cartItem
        ]);
    }

    // Add item to cart
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'book_id' => 'required|exists:books,id',
            'quantity' => 'required|integer|min:1'
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'errors' => $validator->errors()
            ], 422);
        }

        $user = Auth::user();
        $book = Book::find($request->book_id);

        // Get or create cart
        $cart = Cart::firstOrCreate(['user_id' => $user->id]);

        // Check if book already in cart
        $cartItem = CartItem::where('cart_id', $cart->id)
            ->where('book_id', $request->book_id)
            ->first();

        if ($cartItem) {
            // Update quantity
            $cartItem->quantity += $request->quantity;
            $cartItem->save();
        } else {
            // Add new item
            $cartItem = CartItem::create([
                'cart_id' => $cart->id,
                'book_id' => $request->book_id,
                'quantity' => $request->quantity,
                'price' => $book->price
            ]);
        }

        return response()->json([
            'success' => true,
            'message' => 'Item added to cart',
            'data' => $cartItem
        ], 201);
    }

    // Update cart item quantity
    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'quantity' => 'required|integer|min:1'
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'errors' => $validator->errors()
            ], 422);
        }

        $cartItem = CartItem::find($id);

        if (!$cartItem) {
            return response()->json([
                'success' => false,
                'message' => 'Item not found'
            ], 404);
        }

        $cartItem->update(['quantity' => $request->quantity]);

        return response()->json([
            'success' => true,
            'message' => 'Cart updated',
            'data' => $cartItem
        ]);
    }

    // Remove item from cart
    public function destroy($id)
    {
        $cartItem = CartItem::find($id);

        if (!$cartItem) {
            return response()->json([
                'success' => false,
                'message' => 'Item not found'
            ], 404);
        }

        $cartItem->delete();

        return response()->json([
            'success' => true,
            'message' => 'Item removed from cart'
        ]);
    }

    // Clear cart
    public function clear()
    {
        $user = Auth::user();
        $cart = Cart::where('user_id', $user->id)->first();

        if ($cart) {
            $cart->items()->delete();
            $cart->delete();
        }

        return response()->json([
            'success' => true,
            'message' => 'Cart cleared'
        ]);
    }

    public function checkout(Request $request)
    {
        $user = Auth::user();
        $cart = Cart::where('user_id', $user->id)->with('items.book')->first();

        if (!$cart || $cart->items->isEmpty()) {
            return response()->json([
                'success' => false,
                'message' => 'Keranjang kosong'
            ], 400);
        }

        $transactions = [];

        foreach ($cart->items as $item) {
            // Cek stok
            $book = $item->book;
            if ($book->stock < $item->quantity) {
                return response()->json([
                    'success' => false,
                    'message' => "Stok buku {$book->title} tidak mencukupi"
                ], 400);
            }

            // Kurangi stok
            $book->stock -= $item->quantity;
            $book->save();

            // Generate order number
            $lastTransaction = \App\Models\Transaction::orderBy('id', 'desc')->first();
            if ($lastTransaction) {
                $lastNumber = (int) substr($lastTransaction->order_number, 4);
                $newNumber = $lastNumber + 1;
            } else {
                $newNumber = 1;
            }
            $orderNumber = "ORD-" . str_pad($newNumber, 4, '0', STR_PAD_LEFT);

            // Buat transaksi
            $transaction = \App\Models\Transaction::create([
                'order_number' => $orderNumber,
                'customer_id' => $user->id,
                'book_id' => $item->book_id,
                'quantity' => $item->quantity,
                'total_amount' => $item->price * $item->quantity
            ]);

            $transactions[] = $transaction;
        }

        // Hapus cart setelah checkout
        $cart->items()->delete();
        $cart->delete();

        return response()->json([
            'success' => true,
            'message' => 'Checkout berhasil',
            'data' => $transactions
        ]);
    }
}
