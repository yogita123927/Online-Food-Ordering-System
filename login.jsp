<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="css/style.css">
<title>Login</title>
</head>

<body class="auth-page">
<%
    String flashMessage = (String) session.getAttribute("flashMessage");
    String flashType = (String) session.getAttribute("flashType");
    if (flashMessage != null) {
        session.removeAttribute("flashMessage");
        session.removeAttribute("flashType");
%>
    <div class="flash-message <%= "success".equals(flashType) ? "success" : "error" %>">
        <%= flashMessage %>
    </div>
<%
    }
%>

<div class="form-box">
<h2>Login</h2>

<form action="LoginServlet" method="post">
<input type="email" name="email" placeholder="Enter Email"><br><br>
<input type="password" name="password" placeholder="Enter Password"><br><br>

<button type="submit">Login</button>
</form>

</div>

</body>
</html>
