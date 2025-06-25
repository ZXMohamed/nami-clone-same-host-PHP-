<?php
//$cors
//$connect db

    $servername = "localhost";
    $username = "hopeadmin";
    $password = "12345";
    $database = "nami-db";

    //*DB connection
    $conn = new mysqli($servername, $username, $password, $database);


    if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
    }

    echo "Connected successfully";

?>