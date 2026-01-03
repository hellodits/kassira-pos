<?php

namespace App\Repositories;

use App\Models\Transaction;
use App\Models\TransactionItem;
use Carbon\Carbon;

class TransactionRepository
{
    public function getAll(array $filters = [])
    {
        $query = Transaction::with(['user', 'items.product']);

        if (isset($filters['from'])) {
            $query->whereDate('created_at', '>=', $filters['from']);
        }

        if (isset($filters['to'])) {
            $query->whereDate('created_at', '<=', $filters['to']);
        }

        return $query->latest()->paginate($filters['per_page'] ?? 15);
    }

    public function findById(int $id): ?Transaction
    {
        return Transaction::with(['user', 'items.product'])->findOrFail($id);
    }

    public function create(array $data): Transaction
    {
        return Transaction::create($data);
    }

    public function addItem(int $transactionId, array $data): TransactionItem
    {
        return TransactionItem::create([
            'transaction_id' => $transactionId,
            'product_id' => $data['product_id'],
            'qty' => $data['qty'],
            'price' => $data['price'],
            'subtotal' => $data['price'] * $data['qty'],
        ]);
    }

    public function getTodaySales(): float
    {
        return Transaction::whereDate('created_at', Carbon::today())->sum('total');
    }

    public function getTodayCount(): int
    {
        return Transaction::whereDate('created_at', Carbon::today())->count();
    }

    public function getWeeklySales(): array
    {
        $sales = [];
        for ($i = 6; $i >= 0; $i--) {
            $date = Carbon::today()->subDays($i);
            $sales[] = [
                'date' => $date->format('Y-m-d'),
                'total' => Transaction::whereDate('created_at', $date)->sum('total'),
            ];
        }
        return $sales;
    }
}
