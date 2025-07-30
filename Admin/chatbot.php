<?php 
error_reporting(0);
include '../Includes/dbcon.php';
include '../Includes/session.php';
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
            background-color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            position: relative;
            background-image: url('img/chat.png');
            background-size: cover;
        }

        .chat-container {
            background-color: #d6d8ff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            transition: box-shadow 0.3s ease;
            width: 600px;
            text-align: left;
            position: relative;
            animation: slideIn 0.5s ease;
            z-index: 50;
            margin-top: 20px; /* Adjust as needed */
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-50px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .chat-box {
            max-height: 300px;
            overflow-y: auto;
            margin-bottom: 10px;
        }

        .user-input {
            width: calc(100% - 20px);
            padding: 10px;
            box-sizing: border-box;
            border: 1px solid #4a4e69; /* Independence */
            border-radius: 4px;
            margin-top: 10px;
        }

        .send-button {
            width: 100%;
            padding: 10px;
            box-sizing: border-box;
            background-color: #597aff; 
            color: #ffffff; /* White */
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-top: 10px;
        }

        .options-container {
            display: flex;
            gap: 10px;
            margin-top: 10px;
            justify-content: center;
        }

        .option-btn {
            padding: 10px;
            background-color: #597aff; 
            color: #ffffff; /* White */
            border: none;
            border-radius: 10px;
            cursor: pointer;
        }

        .option-btn:hover {
            background-color: #00CC99; /* Dark Cerulean */
            color: #fdfdff; /* Baby Powder */
        }

        .chat-profile {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            margin-right: 10px;
        }

        .you-profile {
            background-color: #546A7B; /* Platinum */
            color: #fff; /* White */
            float: right;
        }
        .chat-box div {
    margin-bottom: 20px;
}

        .bot-profile {
            background-color: #1985a1;
            color: #ffffff; /* White */
            float: left;
        }

        .greeting-message {
            display: none;
            font-style: italic;
            color: #000508; 
        }
    </style>
</head>

<body id="page-top">
    <div id="content-wrapper" class="d-flex flex-column">
      <div id="content">
        <!-- TopBar -->
       <?php include "Includes/topbar.php";?>
        <!-- Topbar -->

    <div class="chat-container">
        <div class="chat-box" id="chatBox"></div>
<input type="text" id="userInput" class="user-input" placeholder="Type your query..." onkeydown="handleKeyPress(event)">
        <button class="send-button" onclick="sendMessage()">Send</button>
        <div class="options-container">
            <button class="option-btn" onclick="sendQuery('school')">School Queries</button>
            <button class="option-btn" onclick="sendQuery('fees')">Fee Structure</button>
            <button class="option-btn" onclick="goBack()">Back</button>


        </div>   
    </div>
    
    <script>
        function handleKeyPress(event) {
            if (event.key === 'Enter') {
                sendMessage();
            }
        }

        function sendMessage() {
            const userInput = document.getElementById('userInput');
            const chatBox = document.getElementById('chatBox');

            const userMessage = userInput.value.trim();
            if (userMessage === '') return;

            // Display greeting message when the user sends "hi" or "hello"
            if (userMessage.toLowerCase() === 'hi' || userMessage.toLowerCase() === 'hello') {
                const greetingMessage = "Hi! How can I assist you?";
                chatBox.innerHTML += `<div class="greeting-message">${greetingMessage}</div>`;
                document.querySelector('.greeting-message').style.display = 'block';
            } else {
                // "You" profile on the right
                chatBox.innerHTML += `<div style="text-align: right;"><strong>You:</strong> ${userMessage}</div>`;
                
                // Handle user input and generate bot response (not implemented in this example)
                const botResponse = generateBotResponse(userMessage);

                // "Bot" profile on the left
                chatBox.innerHTML += `<div style="text-align: left;"><img class="chat-profile bot-profile" src="img/ic.png" alt="Bot"><strong>Bot:</strong> ${botResponse}</div>`;
            }

            // Clear user input
            userInput.value = '';

            // Scroll to the bottom of the chat box
            chatBox.scrollTop = chatBox.scrollHeight;
        }

        function sendQuery(queryType) {
            const userInput = document.getElementById('userInput');
            userInput.value = queryType;
            sendMessage();
        }

        function generateBotResponse(userMessage) {
            // Placeholder responses
            if (userMessage.toLowerCase().includes('school')) {
                return ' Welcome to KARMEAL CATHERINE NPS in Mahalipatti,Madurai! We are a school for Grades 1 to 5, including a pre-primary section,with 247 students. Our 8 teachers are experienced and dedicated to making sure every student succeeds. Even though our facilities are simple, we focus on providing excellent education and helping students grow in every way. At KARMEAL CATHERINE NPS, we believe in creating a friendly and supportive environment where learning is exciting and doing your best is what matters most. ';
            } else if (userMessage.toLowerCase().includes('fees')) {
                return 'For information about fees, please contact our School Office.';
            } else {
                return 'I apologize, but I am not programmed to understand that query.';
            }
        }
    function goBack() {
  window.history.back();
}

    </script>
    
</body>
</html>
