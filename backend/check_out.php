<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");
include "db.php";

$visit_id = $_REQUEST['visit_id'] ?? '';
$user_id = $_REQUEST['user_id'] ?? '';

if ($visit_id === '' || $user_id === '') {
    echo json_encode(["code" => 0, "message" => "visit_id and user_id are required"]);
    exit;
}

try {
    $stmt = $conn->prepare(
        "UPDATE visits SET check_out_time = NOW()
         WHERE id = ? AND user_id = ? AND check_out_time IS NULL"
    );
    $stmt->bind_param("ii", $visit_id, $user_id);
    $stmt->execute();

    if ($stmt->affected_rows > 0) {
        echo json_encode(["code" => 1, "message" => "You have checked out. See you again soon!"]);
    } else {
        echo json_encode(["code" => 0, "message" => "No active visit found"]);
    }
} catch (mysqli_sql_exception $e) {
    echo json_encode(["code" => 0, "message" => "Check out failed, please try again"]);
}