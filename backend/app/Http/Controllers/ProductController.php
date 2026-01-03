<?php

namespace App\Http\Controllers;

use App\Http\Requests\ProductRequest;
use App\Services\ProductService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ProductController extends Controller
{
    public function __construct(private ProductService $productService)
    {
    }

    public function index(Request $request): JsonResponse
    {
        $products = $this->productService->getAll($request->all());

        return response()->json([
            'status' => true,
            'message' => 'Products retrieved',
            'data' => $products,
        ]);
    }

    public function store(ProductRequest $request): JsonResponse
    {
        $product = $this->productService->create($request->validated());

        return response()->json([
            'status' => true,
            'message' => 'Product created',
            'data' => $product,
        ], 201);
    }

    public function show(int $id): JsonResponse
    {
        $product = $this->productService->getById($id);

        return response()->json([
            'status' => true,
            'message' => 'Product retrieved',
            'data' => $product,
        ]);
    }

    public function update(ProductRequest $request, int $id): JsonResponse
    {
        $product = $this->productService->update($id, $request->validated());

        return response()->json([
            'status' => true,
            'message' => 'Product updated',
            'data' => $product,
        ]);
    }

    public function destroy(int $id): JsonResponse
    {
        $this->productService->delete($id);

        return response()->json([
            'status' => true,
            'message' => 'Product deleted',
        ]);
    }

    public function lowStock(): JsonResponse
    {
        $products = $this->productService->getLowStock();

        return response()->json([
            'status' => true,
            'message' => 'Low stock products retrieved',
            'data' => $products,
        ]);
    }
}
