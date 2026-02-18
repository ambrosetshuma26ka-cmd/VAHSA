<?php
// Start the session
session_start();

// PayFast Sandbox Merchant Details
$merchant_id = "10035315"; // Sandbox merchant ID
$merchant_key = "4boy9jg0fjjs1"; // Sandbox merchant key
$passphrase = "vvqrjybe8hkki"; // Sandbox passphrase (replace with the actual sandbox passphrase)
$return_url = 'http://localhost/VAHSA/success.php';
$cancel_url = 'http://localhost/VAHSA/cancel.php';
$notify_url = 'http://localhost/VAHSA/notify.php';

// Retrieve billing information from session
$first_name = $_SESSION['first_name'] ?? 'N/A';
$last_name = $_SESSION['last_name'] ?? 'N/A';
$company_name = $_SESSION['medical_practice_type'] ?? '';
$street_address = $_SESSION['street_address'] ?? 'N/A';
$city = $_SESSION['city'] ?? 'N/A';
$postal_code = $_SESSION['postal_code'] ?? 'N/A';
$province = $_SESSION['province'] ?? 'N/A';
$country = $_SESSION['country'] ?? 'N/A';
$email = $_SESSION['email'] ?? '';

// Fetch service details from session
$query_name = $_SESSION['query_name'] ?? 'N/A';
$total_price = $_SESSION['total_price'] ?? 0;

// Validate and format total_price
if (!is_numeric($total_price) || $total_price <= 0) {
    // Log the error or handle it gracefully
    die('Invalid amount. Please try again.');
}

// Format the price to 2 decimal places for PayFast
$amount = number_format((float)$total_price, 2, '.', '');

// Generate a unique reference for the transaction
$reference = uniqid("VAHSA_");

// PayFast Sandbox URL
$payfast_url = "https://sandbox.payfast.co.za/eng/process";

// Payment Data
$data = [
    'merchant_id' => $merchant_id,
    'merchant_key' => $merchant_key,
    'return_url' => $return_url,
    'cancel_url' => $cancel_url,
    'notify_url' => $notify_url,
    'name_first' => $first_name,
    'name_last' => $last_name,
    'email_address' => $email,
    'm_payment_id' => $reference, // Unique transaction ID
    'amount' => $amount, // Formatted amount in ZAR
    'item_name' => $query_name
];

// Signature Generation (For security)
$pfOutput = '';
foreach( $data as $key => $val ) {
    if (!empty($val)) {
        $pfOutput .= $key .'='. urlencode(trim($val)) .'&';
    }
}
$pfOutput = substr($pfOutput, 0, -1); // Remove last ampersand

// If using the passphrase, append it to the signature string
if (!empty($passphrase)) {
    $pfOutput .= '&passphrase=' . urlencode($passphrase);
}

// Generate the signature using md5
$signature = md5($pfOutput);

// Append signature to data
$data['signature'] = $signature;

// Build PayFast URL with query parameters
$payfast_url .= '?' . http_build_query($data);

// Redirect to PayFast for payment
header('Location: ' . $payfast_url);
exit();
?>
