<?php

namespace App\Services;

use App\Repositories\TransactionRepository;
use App\Repositories\ProductRepository;
use Illuminate\Support\Facades\DB;

class TransactionService
{
    public function __construct(
        private TransactionRepository $transactionRepository,
        private ProductRepository $productRepository
    ) {
    }

    public function getAll(array $filters = [])
    {
        return $this->transactionRepository->getAll($filters);
    }

    public function getById(int $id)
    {
        return $this->transactionRepository->findById($id);
    }

    public function create(int $userId, array $data)
    {
        return DB::transaction(function () use ($userId, $data) {
            $transaction = $this->transactionRepository->create([
                'user_id' => $userId,
                'total' => $data['total'],
                'payment_method' => $data['payment_method'],
                'discount' => $data['discount'] ?? 0,
                'tax' => $data['tax'] ?? 0,
            ]);

            foreach ($data['items'] as $item) {
                $this->transactionRepository->addItem($transaction->id, $item);
                $this->productRepository->decreaseStock($item['product_id'], $item['qty']);
            }

            return $this->transactionRepository->findById($transaction->id);
        });
    }
}
