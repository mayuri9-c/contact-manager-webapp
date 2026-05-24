<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Contact</title>
</head>
<body>

<h2>Add Contact</h2>

<form action="addContact" method="post">

    Name:<br>
    <input type="text" name="name"><br><br>

    Email:<br>
    <input type="email" name="email"><br><br>

    Phone:<br>
    <input type="text" name="phone"><br><br>

    <button type="submit">Save Contact</button>

</form>

<p style="color:red;">
    ${error}
</p>

</body>
</html>