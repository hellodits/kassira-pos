<?php

namespace App\Services;

use App\Repositories\TransactionRepository;
use App\Repositories\ProductRepository;

class DashboardService
{
    public function __construct(
        private TransactionRepository $transactionRepository,
        private ProductRepository $productRepository
    ) {
    }

    public function getSummary(): array
    {
        return [
            'today_sales' => $this->transactionRepository->getTodaySales(),
            'today_transactions' => $this->transactionRepository->getTodayCount(),
            'total_products' => $this->productRepository->count(),
            'low_stock_count' => $this->productRepository->getLowStockCount(),
            'weekly_sales' => $this->transactionRepository->getWeeklySales(),
        ];
    }
}
