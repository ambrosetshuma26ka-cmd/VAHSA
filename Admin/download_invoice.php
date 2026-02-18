<?php
// download_invoice.php

// Start session if not already started
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}

// Include database connection
include("includes/db_connection.php");/ Update with the correct path

// Check if user is authenticated
if (!isset($_SESSION['user_id'])) {
    http_response_code(403);
    die("Access denied.");
}

$user_id = $_SESSION['user_id'];

// Validate and sanitize the 'query_id' parameter
if (!isset($_GET['query_id']) || !is_numeric($_GET['query_id'])) {
    http_response_code(400);
    die("Invalid query ID.");
}

$query_id = intval($_GET['query_id']);

// Prepare a statement to fetch the invoice file path
$sql = "SELECT invoice_med FROM medicolegal WHERE medico_id = ? AND user_id = ?";
$stmt = $conn->prepare($sql);
if (!$stmt) {
    http_response_code(500);
    die("Prepare failed: (" . $conn->errno . ") " . $conn->error);
}
$stmt->bind_param("ii", $query_id, $user_id);
$stmt->execute();
$stmt->bind_result($invoice_med);
$stmt->fetch();
$stmt->close();

if (empty($invoice_med)) {
    http_response_code(404);
    die("Invoice not found.");
}

// Define the absolute path to the invoices directory
$invoices_dir = realpath(__DIR__ . '/invoices'); // Adjust if your invoices directory is elsewhere

// Ensure the invoices directory exists
if ($invoices_dir === false) {
    http_response_code(500);
    die("Invoices directory not found.");
}

// Resolve the absolute path of the invoice file
$file_path = realpath($invoices_dir . '/' . $invoice_med);

// Verify that the file exists and is within the invoices directory
if ($file_path === false || strpos($file_path, $invoices_dir) !== 0 || !file_exists($file_path)) {
    http_response_code(404);
    die("File does not exist.");
}

// Determine the file's MIME type
$finfo = finfo_open(FILEINFO_MIME_TYPE);
$mime_type = finfo_file($finfo, $file_path);
finfo_close($finfo);

// Set headers to initiate file download
header('Content-Description: File Transfer');
header('Content-Type: ' . $mime_type);
header('Content-Disposition: attachment; filename="' . basename($file_path) . '"');
header('Expires: 0');
header('Cache-Control: must-revalidate');
header('Pragma: public');
header('Content-Length: ' . filesize($file_path));

// Clear output buffering to avoid memory issues
ob_clean();
flush();

// Read the file and output its contents
readfile($file_path);
exit;
?>
