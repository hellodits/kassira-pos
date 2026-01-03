<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return ['message' => 'KASSIRA API', 'version' => '1.0.0'];
});
