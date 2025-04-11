<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Axolotl</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<h1>Update Axolotl</h1>

<form action="/axolotls/update/${axolotl.id?c}" method="post">
    <label>ID: <input type="text" name="id" value="${axolotl.id?c}" readonly></label><br>

    <label>Name: <input type="text" name="name" value="${axolotl.name}" required></label><br>
    <label>Description: <textarea name="description" required>${axolotl.description}</textarea></label><br>
    <label>Color: <input type="text" name="color" value="${axolotl.color}" required></label><br>
    <label>Age: <input type="number" name="age" value="${axolotl.age}" required></label><br>
    <label>Active Date: <input type="date" name="activeDate" value="${axolotl.activeDate}" required></label><br>

    <button type="submit">Update</button>
</form>

<a href="/axolotls/${axolotl.id?c}">Back to Details</a>
</body>
</html>
