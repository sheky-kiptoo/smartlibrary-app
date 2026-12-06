<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");
include "db.php";

$user_id = $_REQUEST['user_id'] ?? '';
$device_name = trim($_REQUEST['device_name'] ?? '');
$serial_number = trim($_REQUEST['serial_number'] ?? '');

if ($user_id === '' || $device_name === '' || $serial_number === '') {
    echo json_encode(["code" => 0, "message" => "Please fill in all the details"]);
    exit;
}

try {
    $stmt = $conn->prepare(
        "INSERT INTO devices (user_id, device_name, serial_number) VALUES (?, ?, ?)"
    );
    $stmt->bind_param("iss", $user_id, $device_name, $serial_number);
    $stmt->execute();
    echo json_encode([
        "code" => 1,
        "message" => "Device added successfully",
        "device_id" => $conn->insert_id
    ]);
} catch (mysqli_sql_exception $e) {
    echo json_encode(["code" => 0, "message" => "That serial number is already registered"]);
}