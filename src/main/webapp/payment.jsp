<%-- 
    Document   : checkout
    Created on : 21 Sep 2024, 23:22:46
    Author     : janhv
--%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout Page</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <script defer src="scripts/payment.js"></script> <!-- Link to your JS file -->
</head>
<body>
    <div class="container mt-5"> 
        <h2 style="text-align: center;">Checkout</h2>
        <div class="row">
            <div class="col-md-6">
                <h4>Delivery address</h4>
                <p>Pankaj Prajapati<br>Sector-C (21-C), Suryadev Nagar<br>Indore, MADHYA PRADESH 452009</p>
            </div>
        </div>

        <div class="row mt-2">
            <div class="col-md-6">
                <h4 style="color: red;">Select a payment method</h4>
                <div class="form-group">
                    <label for="balance">Your available balance</label>
                    <input type="text" id="balance" class="form-control" placeholder="Enter code">
                    <button class="btn btn-secondary mt-2">Apply</button>
                </div>

                <div class="form-group">
                    <h5>Another payment method</h5>
                    <div>
                        <input type="radio" id="creditCard" name="paymentMethod" value="Credit/Debit Card">
                        <label for="creditCard">Credit or Debit Card</label>
                    </div>
                    <div>
                        <div class="payment-icons mt-0">
                            <img src="img/products/visa-card-logo-9.png" alt="Visa" style="width: 50px; margin-right: 10px;">
                            <img src="img/products/png-transparent-logo-mastercard-product-font-mastercard-text-orange-logo-thumbnail.png" alt="MasterCard" style="width: 50px; margin-right: 10px;">
                            <img src="img/products/download.jpg" alt="Maestro" style="width: 50px; margin-right: 10px;">
                            <img src="img/products/Rupay-Logo.png" alt="RuPay" style="width: 50px; margin-right: 10px;">
                            <!-- Add other payment method logos as needed -->
                        </div>
                    </div>
                    <div>
                        <input type="radio" id="netBanking" name="paymentMethod" value="Net Banking">
                        <label for="netBanking">Net Banking</label>
                        <select class="form-control mt-2">
                            <option value="HDFC">HDFC</option>
                            <option value="ICICI">ICICI</option>
                            <option value="SBI">SBI</option>
                        </select>
                    </div>
                    <div>
                        <input type="radio" id="upi" name="paymentMethod" value="UPI">
                        <label for="upi">Other UPI Apps</label>
                    </div>
                    <div>
                        <input type="radio" id="emi" name="paymentMethod" value="EMI">
                        <label for="emi">EMI</label>
                    </div>
                    <div>
                        <input type="radio" id="cod" name="paymentMethod" value="Cash on Delivery">
                        <label for="cod">Cash on Delivery/Pay on Delivery</label>
                    </div>
                </div>
            </div>

            <div class="col-md-4 offset-md-2">
                <h4>Order Summary</h4>
                <p>Items: ?10,965.00</p>
                <p>Delivery: ?400.00</p>
                <p>Total: ?11,365.00</p>
                <p>Promotion Applied: -?400.00</p>
                <h5 id="orderTotal">Order Total: ?10,965.00</h5>
            </div>
        </div>

        <div class="row mt-1">
            <div class="col-md-10">
                <!-- Added JavaScript to show "Your item is placed" message -->
                <button id="paymentButton" class="btn btn-primary" onclick="placeOrder()">Use this payment method</button>
                <!-- This is where the message will be displayed -->
                <div id="orderMessage" class="mt-3" style="display: none; color: green; font-weight: bold;"></div>
            </div>
        </div>
    </div>

    <script>
        // JavaScript function to show the order placed message
        function placeOrder() {
            // Show a message when the button is clicked
            document.getElementById('orderMessage').style.display = 'block';
            document.getElementById('orderMessage').innerHTML = 'Your item is placed!';
        }
    </script>
</body>
</html>