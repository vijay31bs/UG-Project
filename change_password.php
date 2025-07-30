<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Change Password</title>
    <style>
        /* Your CSS styles */
    </style>
</head>

<body>
    <div class="change-password-container">
        <form id="changePasswordForm">
            <div class="form-group">
                <input type="password" id="currentPassword" name="currentPassword" placeholder="Current Password" required>
            </div>

            <div class="form-group">
                <input type="password" id="newPassword" name="newPassword" placeholder="New Password" required>
            </div>

            <div class="form-group">
                <input type="password" id="confirmNewPassword" name="confirmNewPassword" placeholder="Confirm New Password" required>
            </div>

            <button type="button" onclick="changePassword()">Change Password</button>
        </form>
    </div>

    <script>
        function changePassword() {
            // Fetch the values
            const currentPassword = document.getElementById('currentPassword').value;
            const newPassword = document.getElementById('newPassword').value;
            const confirmNewPassword = document.getElementById('confirmNewPassword').value;

            // Validate if new password matches the confirmation
            if (newPassword !== confirmNewPassword) {
                alert('New password and confirm password do not match.');
                return;
            }

            // Send the data to the server using a method like fetch or XMLHttpRequest
            fetch('change_password.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: `currentPassword=${encodeURIComponent(currentPassword)}&newPassword=${encodeURIComponent(newPassword)}`,
            })
                .then(response => response.json())
                .then(data => {
                    // Handle the response from the server
                    if (data.success) {
                        alert('Password changed successfully!');
                        // Redirect to another page if needed
                        // window.location.href = 'dashboard.php';
                    } else {
                        alert('Failed to change password. Please check your current password.');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('An error occurred. Please try again later.');
                });
        }
    </script>
</body>

</html>
