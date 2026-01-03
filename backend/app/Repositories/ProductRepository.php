<?php

namespace App\Repositories;

use App\Models\Product;

class ProductRepository
{
    public function getAll(array $filters = [])
    {
        $query = Product::query();

        if (isset($filters['search'])) {
            $query->where('name', 'like', "%{$filters['search']}%");
        }

        if (isset($filters['category'])) {
            $query->where('category', $filters['category']);
        }

        return $query->paginate($filters['per_page'] ?? 15);
    }

    public function findById(int $id): ?Product
    {
        return Product::findOrFail($id);
    }

    public function create(array $data): Product
    {
        return Product::create($data);
    }

    public function update(int $id, array $data): Product
    {
        $product = $this->findById($id);
        $product->update($data);
        return $product;
    }

    public function delete(int $id): void
    {
        Product::destroy($id);
    }

    public function getLowStock(int $threshold = 10)
    {
        return Product::where('stock', '<=', $threshold)
            ->where('is_active', true)
            ->get();
    }

    public function getLowStockCount(int $threshold = 10): int
    {
        return Product::where('stock', '<=', $threshold)
            ->where('is_active', true)
            ->count();
    }

    public function count(): int
    {
        return Product::count();
    }

    public function decreaseStock(int $productId, int $qty): void
    {
        $product = $this->findById($productId);
        $product->decrement('stock', $qty);
    }
}
