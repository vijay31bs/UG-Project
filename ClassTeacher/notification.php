<?php
error_reporting(0);
include ('../Includes/dbcon.php');
//include '../Includes/session.php';

$today = date('Y-m-d');
$sql = "SELECT * FROM tblclassteacher WHERE DATE_FORMAT(dateCreated, '%m-%d') = DATE_FORMAT('$today', '%m-%d')";

// Perform the query
$result = $conn->query($sql);

// Check if the query returned any rows
if ($result->num_rows > 0) {
    // Output data of each row
    while ($row = $result->fetch_assoc()) {
        $firstName = $row["firstName"];
        $classArmId= $row["classArmId"];

        // Send birthday wishes notification to each student
        $subject = "Happy Birthday, $firstName!";
        $message = "Dear $firstName,\n\nHappy Birthday! We hope you have a fantastic day.\n\nBest wishes,\nYour School";
    }
}
$conn->close();

// Function to send in-app notifications
function sendInAppNotification($emailAddress, $subject, $message) {
    // Implement your logic to send in-app notifications
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <meta name="description" content="">
  <meta name="author" content="">
  <link href="img/logo/l1.jpg" rel="icon">
    <?php include 'includes/title.php';?>
  <link href="../vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
  <link href="../vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet" type="text/css">
  <link href="css/ruang-admin.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #62a2f5;
            transition: background-color 0.5s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 70vh;
            position: relative;
        }

        .notification-container {
            background-color: #05cbf7;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 600px;
            text-align: center;
            position: relative;
            animation: fadeIn 0.5s ease;
            z-index: 50;
            margin-top: 50px;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        #birthday-wishes {
            margin-top: 20px;
        }

        p {
            font-size: 1.2em;
            color: #546A7B;
        }
        .back {
            position: absolute;
            top: 10px;
            right: 70px;
            background-color: white;
            color: #fafaf7;
            padding: 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            transition: background-color 0.3s ease, color 0.3s ease;
        }
        .back:hover {
            background-color: #e6e6e3;
        } 
    </style>
</head>

<body>
<div class="back">
 <a href="./index.php">Back</a></div>
    <div class="notification-container">
        <h2>Birthday Wishes</h2>
        <h3>Happy Birthday</h3>
        <div id="birthday-wishes">   
        </div>
    </div>
</body>
</html>
