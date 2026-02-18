<?php
// Include database connection and mailer setup
require 'includes/db_connection.php';
require 'mailer.php';

$errors = []; // Array to collect errors
$uploadDir = 'uploads/'; // Directory to store uploaded files

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Retrieve and sanitize input data
    $name = filter_input(INPUT_POST, 'name', FILTER_SANITIZE_STRING);
    $invoice = filter_input(INPUT_POST, 'invoice', FILTER_SANITIZE_STRING);
    $email = filter_input(INPUT_POST, 'email', FILTER_VALIDATE_EMAIL);
    $description = filter_input(INPUT_POST, 'description', FILTER_SANITIZE_STRING);

    // Validate required fields and email format
    if (!$name || !$invoice || !$email || !$description) {
        $errors[] = "All fields are required, and email must be valid.";
    }

    // Handle file upload for proof of payment
    $proofFilePath = '';
    if (isset($_FILES['proof']) && $_FILES['proof']['error'] === UPLOAD_ERR_OK) {
        $proofFilePath = $uploadDir . basename($_FILES['proof']['name']);
        if (!move_uploaded_file($_FILES['proof']['tmp_name'], $proofFilePath)) {
            $errors[] = "Error uploading proof of payment file.";
        }
    } else {
        $errors[] = "Proof of payment file is required.";
    }

    // Handle multiple supporting documents upload (if any)
    $supportingDocs = [];
    if (isset($_FILES['supporting_docs']) && count($_FILES['supporting_docs']['tmp_name']) > 0) {
        foreach ($_FILES['supporting_docs']['tmp_name'] as $key => $tmpName) {
            if (!empty($tmpName)) {
                $filePath = $uploadDir . basename($_FILES['supporting_docs']['name'][$key]);
                if (move_uploaded_file($tmpName, $filePath)) {
                    $supportingDocs[] = $filePath;
                } else {
                    $errors[] = "Error uploading file: " . $_FILES['supporting_docs']['name'][$key];
                }
            }
        }
    }

    // Proceed if no errors
    if (empty($errors)) {
        // Prepare data for database insertion
        $stmt = $db->prepare("INSERT INTO refund_requests (name, invoice, email, description, proof_path, supporting_docs) VALUES (?, ?, ?, ?, ?, ?)");
        if ($stmt) {
            $supportingDocsSerialized = serialize($supportingDocs);
            $stmt->bind_param("ssssss", $name, $invoice, $email, $description, $proofFilePath, $supportingDocsSerialized);

            if ($stmt->execute()) {
                // Email details
                $subject = "New Refund Request Submitted";
                $message = "<p>A new refund request has been submitted.</p>
                            <p><strong>Name:</strong> $name</p>
                            <p><strong>Invoice:</strong> $invoice</p>
                            <p><strong>Email:</strong> $email</p>
                            <p><strong>Description:</strong> $description</p>";

                $attachments = array_merge([$proofFilePath], $supportingDocs);

                // Attempt to send email
                if (sendEmail("ambrosetshuma26.ka@gmail.com", $subject, $message, $attachments)) {
                    echo "<script>alert('Refund request submitted successfully.'); window.location.href = 'confirmation-page.html';</script>";
                } else {
                    $errors[] = "Refund submitted, but email could not be sent.";
                }
            } else {
                $errors[] = "Database insertion failed.";
            }
            $stmt->close();
        } else {
            $errors[] = "Failed to prepare the database statement.";
        }
    }
}

// Display errors if any
if (!empty($errors)) {
    echo "<p>Errors:</p><ul>";
    foreach ($errors as $error) {
        echo "<li>$error</li>";
    }
    echo "</ul>";
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Refund Request - VAHSA</title>
    <!-- Include your CSS and styling here as per the original form -->
</head>
<body>
    <!-- Your form content as in the original HTML structure -->
    <!-- Only include the form content below for brevity -->
    <div class="refund-page">
        <header class="page-header">
            <h1>Refund Request</h1>
        </header>
        
        <section class="policy-notice">
            <p>Please read the <a href="refund_policy.html" class="policy-link">VAHSA Refund Request Policy</a> before submitting your request.</p>
        </section>
        
        <section class="refund-eligibility">
            <h2>Eligibility for Refunds</h2>
            <p>You are eligible for a refund if:</p>
            <ul>
                <li>You initiated the cancellation within 30 days of purchase</li>
                <li>There was an error in billing</li>
                <li>There was a duplication of payment or error on VAHSA's part</li>
                <li>You have provided all required documentation</li>
            </ul>
        </section>
        
        <section class="refund-form-section">
            <h2>Submit Your Refund Request</h2>
            <form id="refund-form" action="" method="POST" enctype="multipart/form-data" novalidate>
                <div class="form-group">
                    <label for="name">Name (as on registration)</label>
                    <input type="text" id="name" name="name" required minlength="3" pattern="^[A-Za-z\s]{3,}$" title="Name must contain at least 3 letters and no numbers or special characters.">
                </div>
                
                <div class="form-group">
                    <label for="invoice">Invoice Number</label>
                    <input type="text" id="invoice" name="invoice" required minlength="3" pattern="^[A-Za-z0-9]+$" title="Invoice number must be alphanumeric without special characters.">
                </div>
                
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" required>
                </div>
                
                <div class="form-group">
                    <label for="description">Description of Refund Request</label>
                    <textarea id="description" name="description" rows="4" required minlength="10" placeholder="Please provide a detailed description of your refund request."></textarea>
                </div>
                
                <div class="form-group">
                    <label for="proof">Attach Proof of Payment</label>
                    <input type="file" id="proof" name="proof" accept="image/*,application/pdf" required>
                </div>
                
                <div class="form-group">
                    <label for="supporting_docs">Supporting Documentation</label>
                    <input type="file" id="supporting_docs" name="supporting_docs[]" accept="image/*,application/pdf" multiple>
                    <p class="required-doc">Please attach all necessary supporting documents (if applicable)</p>
                </div>
                
                <button type="submit" class="submit-button">Submit Request</button>
            </form>
        </section>
    </div>

</body>
</html>
