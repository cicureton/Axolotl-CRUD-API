<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Axolotls</title>
    <link rel="stylesheet" href="/css/style.css">
</head>

<body>
<h1>${title}</h1>

<a href="/axolotls/createForm">Create New Animal</a>

<form method="get" action="/axolotls/name">
    <input type="text" name="search" placeholder="Search by name..." required>
    <button type="submit">Search</button>
</form>

<#if searching??>
<a href="/axolotls/all">Back to All Axolotls</a>
</#if>

<ul>
    <#list axolotlList as axolotl>
    <li>
        <a href="/axolotls/${axolotl.id?c}">${axolotl.name} (ID: ${axolotl.id?c})</a>
    </li>
</#list>
</ul>


</body>
</html>