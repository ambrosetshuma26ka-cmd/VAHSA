<?php
// Start the session (if not already started)
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}

// Include Composer's autoloader for Dompdf
require 'vendor/autoload.php';

use Dompdf\Dompdf;

// Database configuration
$host = 'localhost';
$db   = 'your_database_name';
$user = 'your_database_user';
$pass = 'your_database_password';
$charset = 'utf8mb4';

// Data Source Name
$dsn = "mysql:host=$host;dbname=$db;charset=$charset";

// PDO options
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

// Establish database connection
try {
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (\PDOException $e) {
    die("Database connection failed: " . $e->getMessage());
}

// Initialize variables
$query_id = $additional_diagnosis_code = $additional_procedure_code = '';
$pre_report = $final_report = '';
$errors = [];

// Handle form submission
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Retrieve and sanitize input
    $query_id = isset($_POST['query_id']) ? intval($_POST['query_id']) : 0;
    $additional_diagnosis_code = isset($_POST['additional_diagnosis_code']) ? trim($_POST['additional_diagnosis_code']) : '';
    $additional_procedure_code = isset($_POST['additional_procedure_code']) ? trim($_POST['additional_procedure_code']) : '';
    $pre_report = isset($_POST['pre_report']) ? trim($_POST['pre_report']) : '';
    $final_report = isset($_POST['final_report']) ? trim($_POST['final_report']) : '';

    // Validate inputs
    if ($query_id <= 0) {
        $errors[] = "Invalid Query ID.";
    }
    // Additional validations can be added here

    if (empty($errors)) {
        // Insert into reports table
        $stmt = $pdo->prepare("INSERT INTO reports (query_id, additional_diagnosis_code, additional_procedure_code, Pre_Report, final_report, invoiced) VALUES (?, ?, ?, ?, ?, 0)");
        try {
            $stmt->execute([$query_id, $additional_diagnosis_code, $additional_procedure_code, $pre_report, $final_report]);
            $report_id = $pdo->lastInsertId();

            // Fetch related data for invoice
            // Assuming you have a users table linked via session or other means
            // For demonstration, let's assume user_id is stored in session
            $user_id = isset($_SESSION['user_id']) ? $_SESSION['user_id'] : 1; // Default to 1 for testing
            $user_stmt = $pdo->prepare("SELECT * FROM users WHERE id = ?");
            $user_stmt->execute([$user_id]);
            $user = $user_stmt->fetch();

            // Fetch query type and price
            $query_stmt = $pdo->prepare("SELECT * FROM manageclinicalcode WHERE id = ?");
            $query_stmt->execute([$query_id]);
            $query = $query_stmt->fetch();

            if (!$query) {
                $errors[] = "Query type not found.";
            } else {
                $query_name = $query['query_name'];
                $price = $query['price'];

                // Calculate total price
                if (strtolower($query_name) === 'unique clinical codes') {
                    // Split the codes by comma and count them
                    $diagnosis_codes = array_filter(array_map('trim', explode(',', $additional_diagnosis_code)));
                    $procedure_codes = array_filter(array_map('trim', explode(',', $additional_procedure_code)));
                    $total_codes = count($diagnosis_codes) + count($procedure_codes);
                    $total_price = $total_codes * $price;
                } else {
                    // For other query types, assume fixed price
                    $total_price = $price;
                }

                // Generate invoice HTML
                ob_start();
                ?>
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset="UTF-8">
                    <title>Invoice #<?php echo $report_id; ?></title>
                    <link rel="stylesheet" href="styles.css">
                    <style>
                        body { font-family: Arial, sans-serif; }
                        .invoice-box {
                            max-width: 800px;
                            margin: auto;
                            padding: 30px;
                            border: 1px solid #eee;
                            box-shadow: 0 0 10px rgba(0, 0, 0, 0.15);
                            font-size: 16px;
                            line-height: 24px;
                            color: #555;
                        }
                        .invoice-box table {
                            width: 100%;
                            line-height: inherit;
                            text-align: left;
                        }
                        .invoice-box table td {
                            padding: 5px;
                            vertical-align: top;
                        }
                        .invoice-box table tr td:nth-child(2) {
                            text-align: right;
                        }
                        .invoice-box table tr.top table td {
                            padding-bottom: 20px;
                        }
                        .invoice-box table tr.information table td {
                            padding-bottom: 40px;
                        }
                        .invoice-box table tr.heading td {
                            background: #eee;
                            border-bottom: 1px solid #ddd;
                            font-weight: bold;
                        }
                        .invoice-box table tr.details td {
                            padding-bottom: 20px;
                        }
                        .invoice-box table tr.item td{
                            border-bottom: 1px solid #eee;
                        }
                        .invoice-box table tr.item.last td {
                            border-bottom: none;
                        }
                        .invoice-box table tr.total td:nth-child(2) {
                            border-top: 2px solid #eee;
                            font-weight: bold;
                        }
                    </style>
                </head>
                <body>
                    <div class="invoice-box">
                        <table>
                            <tr class="top">
                                <td colspan="2">
                                    <table>
                                        <tr>
                                            <td class="title">
                                                <h2>Invoice</h2>
                                            </td>
                                            <td>
                                                Invoice #: <?php echo $report_id; ?><br>
                                                Created: <?php echo date('Y-m-d'); ?><br>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            
                            <tr class="information">
                                <td colspan="2">
                                    <table>
                                        <tr>
                                            <td>
                                                <?php echo htmlspecialchars($user['name']); ?><br>
                                                <?php echo htmlspecialchars($user['address']); ?><br>
                                                <?php echo htmlspecialchars($user['email']); ?>
                                            </td>
                                            
                                            <td>
                                                Company Name<br>
                                                support@company.com
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            
                            <tr class="heading">
                                <td>Description</td>
                                <td>Amount</td>
                            </tr>
                            
                            <tr class="item">
                                <td><?php echo htmlspecialchars($query_name); ?></td>
                                <td><?php echo number_format($price, 2); ?></td>
                            </tr>
                            <?php if (strtolower($query_name) === 'unique clinical codes'): ?>
                                <tr class="item">
                                    <td>Additional Diagnosis Codes (<?php echo count($diagnosis_codes); ?>)</td>
                                    <td><?php echo number_format($count = count($diagnosis_codes), 2); ?></td>
                                </tr>
                                <tr class="item">
                                    <td>Additional Procedure Codes (<?php echo count($procedure_codes); ?>)</td>
                                    <td><?php echo number_format($count = count($procedure_codes), 2); ?></td>
                                </tr>
                            <?php endif; ?>
                            
                            <tr class="total">
                                <td></td>
                                <td>Total: <?php echo number_format($total_price, 2); ?></td>
                            </tr>
                        </table>
                    </div>
                </body>
                </html>
                <?php
                $invoice_html = ob_get_clean();

                // Initialize Dompdf and generate PDF
                $dompdf = new Dompdf();
                $dompdf->loadHtml($invoice_html);

                // (Optional) Setup the paper size and orientation
                $dompdf->setPaper('A4', 'portrait');

                // Render the HTML as PDF
                $dompdf->render();

                // Output the generated PDF to a file
                $output = $dompdf->output();
                $invoice_dir = 'invoices/';
                if (!is_dir($invoice_dir)) {
                    mkdir($invoice_dir, 0777, true);
                }
                $invoice_path = $invoice_dir . 'invoice_' . $report_id . '.pdf';
                file_put_contents($invoice_path, $output);

                // Update the report as invoiced
                $update_stmt = $pdo->prepare("UPDATE reports SET invoiced = 1 WHERE id = ?");
                $update_stmt->execute([$report_id]);

                // Optionally, you can redirect or notify the user
                echo "<div class='success'>Report submitted and invoice generated successfully. <a href='$invoice_path' target='_blank'>View Invoice</a></div>";
            }
        } catch (Exception $e) {
            $errors[] = "An error occurred: " . $e->getMessage();
        }
    }
}

// Fetch all query types for the dropdown
$query_types = [];
try {
    $stmt = $pdo->query("SELECT id, query_name FROM manageclinicalcode");
    $query_types = $stmt->fetchAll();
} catch (Exception $e) {
    $errors[] = "Failed to retrieve query types: " . $e->getMessage();
}
?>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Preliminary Report Submission</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        /* Additional inline styles if needed */
        .container {
            max-width: 800px;
            margin: auto;
            padding: 20px;
        }
        .error {
            background-color: #f2dede;
            color: #a94442;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ebccd1;
            border-radius: 4px;
        }
        .success {
            background-color: #dff0d8;
            color: #3c763d;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #d6e9c6;
            border-radius: 4px;
        }
        form label {
            display: block;
            margin-top: 10px;
        }
        form input[type="text"],
        form textarea,
        form select {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
        }
        form input[type="submit"] {
            margin-top: 15px;
            padding: 10px 15px;
            background-color: #428bca;
            color: #fff;
            border: none;
            cursor: pointer;
        }
        form input[type="submit"]:hover {
            background-color: #3071a9;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Submit Preliminary Report</h1>

        <?php if (!empty($errors)): ?>
            <div class="error">
                <ul>
                <?php foreach ($errors as $error): ?>
                    <li><?php echo htmlspecialchars($error); ?></li>
                <?php endforeach; ?>
                </ul>
            </div>
        <?php endif; ?>

        <form method="POST" action="preliminary_report.php">
            <label for="query_id">Query Type:</label>
            <select name="query_id" id="query_id" required>
                <option value="">-- Select Query Type --</option>
                <?php foreach ($query_types as $type): ?>
                    <option value="<?php echo $type['id']; ?>" <?php echo ($type['id'] == $query_id) ? 'selected' : ''; ?>>
                        <?php echo htmlspecialchars($type['query_name']); ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <label for="additional_diagnosis_code">Additional Diagnosis Codes (comma-separated):</label>
            <input type="text" name="additional_diagnosis_code" id="additional_diagnosis_code" value="<?php echo htmlspecialchars($additional_diagnosis_code); ?>">

            <label for="additional_procedure_code">Additional Procedure Codes (comma-separated):</label>
            <input type="text" name="additional_procedure_code" id="additional_procedure_code" value="<?php echo htmlspecialchars($additional_procedure_code); ?>">

            <label for="pre_report">Preliminary Report:</label>
            <textarea name="pre_report" id="pre_report" rows="5" required><?php echo htmlspecialchars($pre_report); ?></textarea>

            <label for="final_report">Final Report:</label>
            <textarea name="final_report" id="final_report" rows="5" required><?php echo htmlspecialchars($final_report); ?></textarea>

            <input type="submit" value="Submit Report">
        </form>
    </div>
</body>
</html>
