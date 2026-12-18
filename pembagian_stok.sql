START TRANSACTION;

UPDATE inventory_lots l
JOIN products p ON p.product_id = l.product_id
SET
    l.received_qty = CASE p.product_code
        WHEN 'PRD001' THEN 50 WHEN 'PRD002' THEN 40
        WHEN 'PRD003' THEN 30 WHEN 'PRD004' THEN 25
        WHEN 'PRD005' THEN 15 WHEN 'PRD006' THEN 7
        WHEN 'PRD007' THEN 5 WHEN 'PRD008' THEN 4
        WHEN 'PRD009' THEN 5 WHEN 'PRD010' THEN 20
    END,
    l.remaining_qty = CASE p.product_code
        WHEN 'PRD001' THEN 50 WHEN 'PRD002' THEN 40
        WHEN 'PRD003' THEN 30 WHEN 'PRD004' THEN 25
        WHEN 'PRD005' THEN 15 WHEN 'PRD006' THEN 7
        WHEN 'PRD007' THEN 5 WHEN 'PRD008' THEN 4
        WHEN 'PRD009' THEN 5 WHEN 'PRD010' THEN 20
    END
WHERE l.lot_number LIKE 'LOT-DEMO-%';

INSERT INTO inventory_lots
(receipt_item_id, product_id, bin_id, lot_number,
 received_qty, remaining_qty, unit_cost, received_at,
 expiry_date, status, created_at)
SELECT
    l.receipt_item_id, l.product_id, 17,
    CONCAT('LOT-DIST-', p.product_code, '-WH002'),
    CASE p.product_code
        WHEN 'PRD001' THEN 30 WHEN 'PRD002' THEN 25
        WHEN 'PRD003' THEN 20 WHEN 'PRD004' THEN 15
        WHEN 'PRD005' THEN 10 WHEN 'PRD006' THEN 5
        WHEN 'PRD007' THEN 4 WHEN 'PRD008' THEN 3
        WHEN 'PRD009' THEN 3 WHEN 'PRD010' THEN 12
    END,
    CASE p.product_code
        WHEN 'PRD001' THEN 30 WHEN 'PRD002' THEN 25
        WHEN 'PRD003' THEN 20 WHEN 'PRD004' THEN 15
        WHEN 'PRD005' THEN 10 WHEN 'PRD006' THEN 5
        WHEN 'PRD007' THEN 4 WHEN 'PRD008' THEN 3
        WHEN 'PRD009' THEN 3 WHEN 'PRD010' THEN 12
    END,
    l.unit_cost, l.received_at, l.expiry_date, 'active', NOW()
FROM inventory_lots l
JOIN products p ON p.product_id = l.product_id
WHERE l.lot_number LIKE 'LOT-DEMO-%'
ON DUPLICATE KEY UPDATE
    received_qty = VALUES(received_qty),
    remaining_qty = VALUES(remaining_qty),
    bin_id = VALUES(bin_id);

INSERT INTO inventory_lots
(receipt_item_id, product_id, bin_id, lot_number,
 received_qty, remaining_qty, unit_cost, received_at,
 expiry_date, status, created_at)
SELECT
    l.receipt_item_id, l.product_id, 6,
    CONCAT('LOT-DIST-', p.product_code, '-WH003'),
    CASE p.product_code
        WHEN 'PRD001' THEN 20 WHEN 'PRD002' THEN 15
        WHEN 'PRD003' THEN 10 WHEN 'PRD004' THEN 10
        WHEN 'PRD005' THEN 5 WHEN 'PRD006' THEN 3
        WHEN 'PRD007' THEN 3 WHEN 'PRD008' THEN 1
        WHEN 'PRD009' THEN 2 WHEN 'PRD010' THEN 8
    END,
    CASE p.product_code
        WHEN 'PRD001' THEN 20 WHEN 'PRD002' THEN 15
        WHEN 'PRD003' THEN 10 WHEN 'PRD004' THEN 10
        WHEN 'PRD005' THEN 5 WHEN 'PRD006' THEN 3
        WHEN 'PRD007' THEN 3 WHEN 'PRD008' THEN 1
        WHEN 'PRD009' THEN 2 WHEN 'PRD010' THEN 8
    END,
    l.unit_cost, l.received_at, l.expiry_date, 'active', NOW()
FROM inventory_lots l
JOIN products p ON p.product_id = l.product_id
WHERE l.lot_number LIKE 'LOT-DEMO-%'
ON DUPLICATE KEY UPDATE
    received_qty = VALUES(received_qty),
    remaining_qty = VALUES(remaining_qty),
    bin_id = VALUES(bin_id);

COMMIT;