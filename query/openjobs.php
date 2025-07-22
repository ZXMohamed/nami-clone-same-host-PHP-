<?php
include ("../scripts/dbcontroll.php");

header("Access-Control-Allow-Origin: *");
header('Content-Type: application/json; charset=utf-8');

if ($_SERVER["REQUEST_METHOD"] == "GET") {

    echo json_encode(getjobs());
}