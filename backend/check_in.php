<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");
include "db.php";

$user_id = $_REQUEST['user_id'] ?? '';
$device_id = $_REQUEST['device_id'] ?? '';
$kiosk_id = 1; // the main library kiosk that the QR code belongs to

if ($user_id === '') {
    echo json_encode(["code" => 0, "message" => "user_id is required"]);
    exit;
}

try {
    // a student can only have one open visit at a time
    $stmt = $conn->prepare(
        "SELECT id FROM visits WHERE user_id = ? AND check_out_time IS NULL"
    );
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    if ($stmt->get_result()->num_rows > 0) {
        echo json_encode(["code" => 0, "message" => "You are already checked in"]);
        exit;
    }

    // the device is optional, but if given it must belong to this student
    $device = null;
    if ($device_id !== '') {
        $stmt = $conn->prepare("SELECT id FROM devices WHERE id = ? AND user_id = ?");
        $stmt->bind_param("ii", $device_id, $user_id);
        $stmt->execute();
        if ($stmt->get_result()->num_rows == 0) {
            echo json_encode(["code" => 0, "message" => "That device is not registered to you"]);
            exit;
        }
        $device = (int)$device_id;
    }

    // save the visit
    $stmt = $conn->prepare(
        "INSERT INTO visits (user_id, kiosk_id, device_id, channel, check_in_time)
         VALUES (?, ?, ?, 'qr', NOW())"
    );
    $stmt->bind_param("iii", $user_id, $kiosk_id, $device);
    $stmt->execute();

    echo json_encode([
        "code" => 1,
        "message" => "You have checked in successfully",
        "visit_id" => $conn->insert_id
    ]);
} catch (mysqli_sql_exception $e) {
    echo json_encode(["code" => 0, "message" => "Check in failed, please try again"]);
}