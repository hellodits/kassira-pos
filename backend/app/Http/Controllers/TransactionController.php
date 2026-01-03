<?php

namespace App\Http\Controllers;

use App\Http\Requests\TransactionRequest;
use App\Services\TransactionService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class TransactionController extends Controller
{
    public function __construct(private TransactionService $transactionService)
    {
    }

    public function index(Request $request): JsonResponse
    {
        $transactions = $this->transactionService->getAll($request->all());

        return response()->json([
            'status' => true,
            'message' => 'Transactions retrieved',
            'data' => $transactions,
        ]);
    }

    public function store(TransactionRequest $request): JsonResponse
    {
        $transaction = $this->transactionService->create(
            $request->user()->id,
            $request->validated()
        );

        return response()->json([
            'status' => true,
            'message' => 'Transaction created',
            'data' => $transaction,
        ], 201);
    }

    public function show(int $id): JsonResponse
    {
        $transaction = $this->transactionService->getById($id);

        return response()->json([
            'status' => true,
            'message' => 'Transaction retrieved',
            'data' => $transaction,
        ]);
    }
}
