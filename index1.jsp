<!DOCTYPE html>
<html>

<head>
    <title>HTML Login Form</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
    <div class="main">
        <image src="logo1.png" height="120px" width="150px" ></image>
      

        <form action="login_check.jsp" method="post">
            <label for="first">
                <h4> Username:</h4>
            </label>
            <input type="email" name="username" 
                placeholder="Enter your Username" required>

            <label for="password">
                <h4>  Password: </h4>
            </label>
            <input type="password" name="password" 
                placeholder="Enter your Password" required>

            <div class="wrap">
                <button type="submit">
                    Submit
                </button>
            </div>
        </form>
        
        
    </div>
</body>

</html>
