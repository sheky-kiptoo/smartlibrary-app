<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");
include "db.php";

$admission = $_REQUEST['admission_number'] ?? '';
$password = $_REQUEST['password'] ?? '';

$stmt = $conn->prepare(
    "SELECT u.*, i.name AS institution_name
     FROM library_users u
     LEFT JOIN institutions i ON u.institution_id = i.id
     WHERE u.admission_number = ?"
);
$stmt->bind_param("s", $admission);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows > 0) {
    $user = $result->fetch_assoc();

    if (password_verify($password, $user['password_hash'])) {
        unset($user['password_hash']);
        echo json_encode(["code" => 1, "userdetails" => [$user]]);
    } else {
        echo json_encode(["code" => 0, "message" => "Wrong admission number or password"]);
    }
} else {
    echo json_encode(["code" => 0, "message" => "Wrong admission number or password"]);
}