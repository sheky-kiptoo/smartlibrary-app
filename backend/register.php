<?php
header("Content-Type: application/json");
include "db.php";

$first     = trim($_REQUEST['first_name'] ?? '');
$last      = trim($_REQUEST['last_name'] ?? '');
$email     = trim($_REQUEST['email'] ?? '');
$phone     = trim($_REQUEST['phone_number'] ?? '');
$admission = trim($_REQUEST['admission_number'] ?? '');
$password  = $_REQUEST['password'] ?? '';

if ($first === '' || $last === '' || $email === '' || $phone === '' || $admission === '' || $password === '') {
    echo json_encode(["code" => 0, "message" => "Please fill in all the fields"]);
    exit;
}

try {
    $check = $conn->prepare("SELECT 1 FROM library_users WHERE admission_number = ? OR email = ? OR phone_number = ?");
    $check->bind_param("sss", $admission, $email, $phone);
    $check->execute();
    if ($check->get_result()->num_rows > 0) {
        echo json_encode(["code" => 0, "message" => "Admission number, email or phone is already registered"]);
        exit;
    }

    $inst = $conn->query("SELECT id FROM institutions ORDER BY id LIMIT 1")->fetch_assoc();
    if (!$inst) {
        echo json_encode(["code" => 0, "message" => "No institution exists yet. Add one in phpMyAdmin."]);
        exit;
    }
    $institutionId = (int)$inst['id'];

    $hash = password_hash($password, PASSWORD_DEFAULT);

    $stmt = $conn->prepare("INSERT INTO library_users (first_name, last_name, email, phone_number, admission_number, password_hash, institution_id) VALUES (?, ?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("ssssssi", $first, $last, $email, $phone, $admission, $hash, $institutionId);
    $stmt->execute();

    echo json_encode(["code" => 1, "message" => "Registration successful"]);
} catch (Exception $e) {
    echo json_encode(["code" => 0, "message" => "Could not register"]);
}