<?php

header('Cache-Control: public, max-age=86400');

    //$connect db

    $servername = "localhost";
    $username = "root";
    $password = "";
    $database = "nami-db";

    //*DB connection
    $conn = new mysqli($servername, $username, $password, $database);


    if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
    }

?>