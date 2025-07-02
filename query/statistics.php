<?php
include ("../scripts/dbcontroll.php");

header("Access-Control-Allow-Origin: *");

if ($_SERVER["REQUEST_METHOD"] == "GET") {

    echo json_encode(getstatistics());
}