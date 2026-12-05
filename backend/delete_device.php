<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");
include "db.php";

$id = $_REQUEST['id'] ?? '';
$user_id = $_REQUEST['user_id'] ?? '';

if ($id === '' || $user_id === '') {
    echo json_encode(["code" => 0, "message" => "id and user_id are required"]);
    exit;
}

try {
    $stmt = $conn->prepare("DELETE FROM devices WHERE id = ? AND user_id = ?");
    $stmt->bind_param("ii", $id, $user_id);
    $stmt->execute();
    echo json_encode(["code" => 1, "message" => "Device removed"]);
} catch (mysqli_sql_exception $e) {
    echo json_encode(["code" => 0, "message" => "This device has visit records and cannot be removed"]);
}