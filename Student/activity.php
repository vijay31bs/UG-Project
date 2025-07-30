<?php
include('../Includes/dbcon.php');
?>
<html>
<head>
    <title>Student Dashboard</title>
    <style>
        /* Your CSS styles */
        body {
            font-family: 'Roboto', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #62a2f5; 
            transition: background-color 0.5s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            position: relative;
        }

        header {
            background-color: #62a2f5; /* Platinum */
            color: #fff; /* White */
            padding: 10px;
            text-align: center;
            position: absolute;
            top: 0;
            right: 0;
            left: 0;
            z-index: 100;
            display: flex;
            flex-direction: column; /* Center content vertically */
            align-items: center;
            border-bottom: 2px solid #62a2f5; /* Slate Gray - Border between header and content */
        }
        .activity-container {
        width: 500px;
    margin: 20px auto;
}

.activity {
    background-color: #fff; /* White */
    border-radius: 5px;
    padding: 10px;
    margin-bottom: 20px;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.activity h2 {
    margin-top: 0;
    color: #333; /* Dark Gray */
}

.activity p {
    margin: 0;
    color: #666; /* Medium Gray */
}

    </style>
</head>
<body>
    <header>
        <h1>Welcome to Student Dashboard</h1>
        <h2><a href="./index.php">Back</a></h2>
    </header>
    <div class="activity-container">
        <?php
        // Query to select all rows from the activity table
        $sql = "SELECT * FROM tblactivity";

        // Perform the query
        $result = $conn->query($sql);

        // Check for errors
        if (!$result) {
            die("Error: " . $conn->error);
        }

        // Check if the query returned any rows
        if ($result->num_rows > 0) {
            // Output data of each row
            while ($row = $result->fetch_assoc()) {
                echo "<div class='activity'>";
                echo "<h2>" . $row["activityname"] . "</h2>";
                echo "<p>Date: " . $row["activitydate"] . "</p>";
                echo "<p>Description: " . $row["activitydescription"] . "</p>";
                echo "</div>";
            }
        } else {
            echo "No activities found.";
        }

        // Close the database connection
        $conn->close();
        ?>
    </div>
</body>
</html>
