<?php

namespace App\Services;

use App\Repositories\ProductRepository;

class ProductService
{
    public function __construct(private ProductRepository $productRepository)
    {
    }

    public function getAll(array $filters = [])
    {
        return $this->productRepository->getAll($filters);
    }

    public function getById(int $id)
    {
        return $this->productRepository->findById($id);
    }

    public function create(array $data)
    {
        return $this->productRepository->create($data);
    }

    public function update(int $id, array $data)
    {
        return $this->productRepository->update($id, $data);
    }

    public function delete(int $id): void
    {
        $this->productRepository->delete($id);
    }

    public function getLowStock(int $threshold = 10)
    {
        return $this->productRepository->getLowStock($threshold);
    }
}
