<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="/css/style.css">
    <title>Create Axolotl</title>
</head>
<body>
<h1>Create a New Animal</h1>
<form method="post" action="/axolotls/new">
    <label>Name:</label>
    <input type="text" name="name" required><br>

    <label>Description:</label>
    <textarea name="description" required></textarea><br>

    <label>Color:</label>
    <input type="text" name="color" required><br>

    <label>Age:</label>
    <input type="number" name="age" required><br>

    <label>Active Date:</label>
    <input type="date" name="activeDate" required><br>

    <button type="submit">Create</button>
</form>
<a href="/axolotls/all">Back to List</a>
</body>
</html>