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
    "SELECT v.id, v.channel, v.check_in_time, v.check_out_time, d.device_name
     FROM visits v
     LEFT JOIN devices d ON v.device_id = d.id
     WHERE v.user_id = ?
     ORDER BY v.check_in_time DESC"
);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();

$visits = [];
while ($row = $result->fetch_assoc()) {
    $visits[] = $row;
}

echo json_encode(["code" => 1, "visits" => $visits]);