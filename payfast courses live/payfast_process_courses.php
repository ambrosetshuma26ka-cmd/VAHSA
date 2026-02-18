<?php
session_start();

// PayFast configuration
$merchant_id = "25372399";  // Your PayFast Merchant ID
$merchant_key = "vvqrjybe8hkki";  // Your PayFast Merchant Key
$passphrase = "your_passphrase";  // Passphrase, if required

// Fetch the session data for the course and billing details
$training_theme = $_SESSION['training_theme'] ?? 'N/A';
$num_delegates = $_SESSION['num_delegates'] ?? 0;
$total_price = $_SESSION['total_price_courses'] ?? 0;
$first_name = $_SESSION['first_name'] ?? '';
$last_name = $_SESSION['last_name'] ?? '';
$email = $_SESSION['email'] ?? '';

// PayFast variables
$return_url = "https://yourdomain.com/payment_success.php";
$cancel_url = "https://yourdomain.com/payment_cancel.php";
$notify_url = "https://yourdomain.com/payment_notify.php";

// Generate the payment data
$payment_data = [
    'merchant_id' => $merchant_id,
    'merchant_key' => $merchant_key,
    'return_url' => $return_url,
    'cancel_url' => $cancel_url,
    'notify_url' => $notify_url,
    'name_first' => $first_name,
    'name_last' => $last_name,
    'email_address' => $email,
    'm_payment_id' => 'COURSE_' . uniqid(),  // Unique payment ID
    'amount' => number_format($total_price, 2, '.', ''),  // Amount in cents
    'item_name' => "Training Theme: $training_theme",
    'item_description' => "Training Theme: $training_theme, Delegates: $num_delegates"
];

// Create a signature (optional: if passphrase is required)
$signature_string = http_build_query($payment_data);
if ($passphrase) {
    $signature_string .= '&passphrase=' . urlencode($passphrase);
}
$signature = md5($signature_string);

// Add signature to the payment data
$payment_data['signature'] = $signature;

// PayFast endpoint URL
$payfast_url = "https://www.payfast.co.za/eng/process";

// Build the form with PayFast fields and submit it automatically
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Redirecting to PayFast</title>
</head>
<body onload="document.payfast_form.submit();">
    <h3>Redirecting to PayFast, please wait...</h3>
    <form action="<?php echo $payfast_url; ?>" method="POST" name="payfast_form">
        <?php
        // Dynamically generate hidden fields for PayFast data
        foreach ($payment_data as $name => $value) {
            echo "<input type='hidden' name='" . htmlspecialchars($name) . "' value='" . htmlspecialchars($value) . "' />";
        }
        ?>
    </form>
</body>
</html>
