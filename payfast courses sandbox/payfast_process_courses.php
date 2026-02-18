<?php
session_start();

// Fetch the session data for the course details
$training_theme = $_SESSION['training_theme'] ?? 'N/A';
$num_delegates = $_SESSION['num_delegates'] ?? 0;
$fee = $_SESSION['fee'] ?? 0;
$total_price = $_SESSION['total_price_courses'] ?? ($fee * $num_delegates);

// Billing information
$first_name = $_SESSION['first_name'] ?? '';
$last_name = $_SESSION['last_name'] ?? '';
$email = $_SESSION['email'] ?? '';

// PayFast live credentials (replace with actual live credentials)
$payfast_merchant_id = '25372399';  // Replace with your live merchant ID
$payfast_secret_key = ' vvqrjybe8hkki';    // Replace with your live secret key
$payfast_live_url = 'https://www.payfast.co.za/eng/process'; // Live URL for PayFast

// Set up the return URLs
$return_url = 'http://localhost/VAHSA/success_courses.php'; // Update with your actual URL
$cancel_url = 'http://localhost/VAHSA/cancel_courses.php';  // Update with your actual URL
$notify_url = 'http://localhost/VAHSA/notify_courses.php';  // Update with your actual URL

// Create a unique reference for the transaction
$reference = uniqid('course_');

// Set up the payment data
$payment_data = [
    'merchant_id' => $payfast_merchant_id,
    'merchant_key' => $payfast_secret_key,
    'return_url' => $return_url,
    'cancel_url' => $cancel_url,
    'notify_url' => $notify_url,
    'name_first' => $first_name,
    'name_last' => $last_name,
    'email_address' => $email,
    'm_payment_id' => $reference,
    'amount' => number_format($total_price, 2, '.', ''),
    'item_name' => $training_theme,
    'item_description' => "Payment for $num_delegates delegate(s) at $training_theme.",
    'custom_int1' => $num_delegates,
];

// Generate the signature
$signature_string = implode('&', array_map(function($key) use ($payment_data) {
    return "$key=" . urlencode($payment_data[$key]);
}, array_keys($payment_data)));

$signature = md5($signature_string);

// Add the signature to the payment data
$payment_data['signature'] = $signature;

// Redirect to PayFast
header('Location: ' . $payfast_live_url . '?' . http_build_query($payment_data));
exit();
?>
