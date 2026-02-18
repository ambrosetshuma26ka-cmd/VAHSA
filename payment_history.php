<?php
session_start();
include 'includes/db_connection.php';
require 'dompdf/autoload.inc.php';

use Dompdf\Dompdf;

// Check if the user is logged in
if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit;
}

// Get the user email
$user_email = $_SESSION['user_email'];

// Fetch payment data from all three tables
$query = "
    SELECT 'receipt_courses' AS source, created_at, training_theme AS description, total_price 
    FROM receipt_courses 
    WHERE user_email = ?
    UNION
    SELECT 'receipt_med' AS source, created_at, query_type AS description, total_price 
    FROM receipt_med 
    WHERE user_email = ?
    UNION
    SELECT 'invoices' AS source, created_at, query_name AS description, total_price 
    FROM invoices 
    WHERE user_email = ?
    ORDER BY created_at DESC";

$stmt = $conn->prepare($query);
$stmt->bind_param("sss", $user_email, $user_email, $user_email);
$stmt->execute();
$result = $stmt->get_result();

// Generate payment history in HTML
$html = '<h2>Payment History Statement</h2>
<table border="1" cellpadding="10" cellspacing="0">
    <thead>
        <tr>
            <th>Date</th>
            <th>Description</th>
            <th>Total Price</th>
        </tr>
    </thead>
    <tbody>';

while ($row = $result->fetch_assoc()) {
    $html .= '
        <tr>
            <td>' . date('Y-m-d', strtotime($row['created_at'])) . '</td>
            <td>' . htmlspecialchars($row['description']) . '</td>
            <td>' . number_format($row['total_price'], 2) . '</td>
        </tr>';
}

$html .= '</tbody></table>';

// Check if user wants to download the PDF
if (isset($_GET['download_pdf'])) {
    // Create a PDF using Dompdf
    $dompdf = new Dompdf();
    $dompdf->loadHtml($html);
    $dompdf->setPaper('A4', 'portrait');
    $dompdf->render();
    
    // Output the generated PDF
    $dompdf->stream('Payment_History_Statement.pdf', array("Attachment" => true));
    exit;
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment History</title>
    <link rel="stylesheet" href="assets/styles01.css">
</head>
<body>
    <main>
        <h2>Payment History</h2>
        
        <!-- Display the payment history table -->
        <?php echo $html; ?>

        <!-- Button to download PDF -->
        <form method="GET" action="payment_history.php">
            <input type="hidden" name="download_pdf" value="1">
            <button type="submit">Download Payment Statement as PDF</button>
        </form>
    </main>
</body>
</html>
<?php
$conn->close();
?>
