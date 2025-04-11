<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Critter Canvas - ${axolotl.name}</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<h1>${axolotl.name}</h1>
<p><strong>ID:</strong> ${axolotl.id?c}</p>
<p><strong>Description:</strong> ${axolotl.description}</p>
<p><strong>Color:</strong> ${axolotl.color}</p>
<p><strong>Age:</strong> ${axolotl.age}</p>
<p><strong>Active Date:</strong> ${axolotl.activeDate}</p>

<a href="/axolotls/update/${axolotl.id?c}">Edit</a> |
<a href="/axolotls/delete/${axolotl.id?c}">Delete</a> |
<a href="/axolotls/all">Back to List</a>
</body>
</html>
