<?php
include ("../scripts/dbcontroll.php");

if ($_SERVER["REQUEST_METHOD"] == "GET") {

    echo json_encode(getstatistics());
}