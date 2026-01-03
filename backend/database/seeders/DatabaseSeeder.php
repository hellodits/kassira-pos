<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\Product;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // Create users
        User::create([
            'name' => 'Owner',
            'email' => 'owner@kassira.com',
            'password' => bcrypt('password'),
            'role' => 'owner',
        ]);

        User::create([
            'name' => 'Admin',
            'email' => 'admin@kassira.com',
            'password' => bcrypt('password'),
            'role' => 'admin',
        ]);

        User::create([
            'name' => 'Kasir',
            'email' => 'kasir@kassira.com',
            'password' => bcrypt('password'),
            'role' => 'kasir',
        ]);

        // Create sample products
        $categories = ['Electronics', 'Food', 'Beverages', 'Snacks'];
        
        for ($i = 1; $i <= 50; $i++) {
            Product::create([
                'name' => 'Product ' . $i,
                'description' => 'Description for product ' . $i,
                'price' => rand(10000, 500000),
                'stock' => rand(0, 100),
                'category' => $categories[array_rand($categories)],
                'is_active' => true,
            ]);
        }
    }
}
