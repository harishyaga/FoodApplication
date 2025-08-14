<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmation</title>
    <link rel="stylesheet" href="OrderConfirmationStyle.css">
</head>
<body>
    <div class="container">
        <div class="confirmation-card">
            <div class="header">
                <h1>Order Confirmed!</h1>
                <p>Thank you for your purchase</p>
            </div>

            <div class="progress-container">
                <div class="progress-bar">
                    <div class="progress-fill"></div>
                </div>

                <div class="bike-container">
                    <div class="bike-icon">
                        🚲
                    </div>
                </div>

                <div class="steps">
                    <div class="step">
                        <div class="step-icon">📦</div>
                        <span>Order Placed</span>
                    </div>
                    <div class="step">
                        <div class="step-icon completion-icon">✓</div>
                        <span>Confirmed</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="OrderConfirmationJs.js"></script>
</body>
</html>