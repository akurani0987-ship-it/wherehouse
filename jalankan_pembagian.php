<?php

require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Illuminate\Support\Facades\DB;

try {
    $sql = file_get_contents(__DIR__.'/pembagian_stok.sql');
    $statements = array_filter(array_map('trim', explode(';', $sql)));

    foreach ($statements as $statement) {
        DB::unprepared($statement);
    }

    echo "PEMBAGIAN STOK BERHASIL!\n";

    $data = DB::table('warehouses as w')
        ->join('zones as z', 'w.warehouse_id', '=', 'z.warehouse_id')
        ->join('racks as r', 'z.zone_id', '=', 'r.zone_id')
        ->join('bins as b', 'r.rack_id', '=', 'b.rack_id')
        ->join('inventory_lots as l', 'b.bin_id', '=', 'l.bin_id')
        ->join('products as p', 'l.product_id', '=', 'p.product_id')
        ->where('l.status', 'active')
        ->select('w.warehouse_name', 'p.product_code', 'p.product_name')
        ->selectRaw('SUM(l.remaining_qty) as total_stok')
        ->groupBy('w.warehouse_name', 'p.product_code', 'p.product_name')
        ->orderBy('w.warehouse_name')
        ->orderBy('p.product_code')
        ->get();

    foreach ($data as $row) {
        echo $row->warehouse_name.' | '.
             $row->product_code.' | '.
             $row->product_name.' | '.
             $row->total_stok.PHP_EOL;
    }

} catch (Throwable $e) {
    echo "ERROR: ".$e->getMessage().PHP_EOL;
    exit(1);
}