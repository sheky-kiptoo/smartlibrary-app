<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");
include "db.php";

$user_id = $_REQUEST['user_id'] ?? '';

if ($user_id === '') {
    echo json_encode(["code" => 0, "message" => "user_id is required"]);
    exit;
}

$stmt = $conn->prepare(
    "SELECT id, user_id, device_name, serial_number, images, created_at
     FROM devices
     WHERE user_id = ?
     ORDER BY created_at DESC"
);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();

$devices = [];
while ($row = $result->fetch_assoc()) {
    $devices[] = $row;
}

echo json_encode(["code" => 1, "devices" => $devices]);