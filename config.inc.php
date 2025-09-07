<?php
$servername = "localhost";
$username = "phpuser";
$password = "1906946Tt/";
$database = "gamehub";
$port = 3306;

$conn = new mysqli($servername, $username, $password, $database, $port);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>