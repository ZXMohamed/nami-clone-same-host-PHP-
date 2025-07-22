<?php
include ("../scripts/dbcontroll.php");

// header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Origin: ". $_SERVER['HTTP_ORIGIN']);
header('Content-Type: application/json; charset=utf-8');
header("Access-Control-Allow-Credentials: true");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");

if ($_SERVER["REQUEST_METHOD"] == "GET") {

    echo json_encode(getportfolioscategory());
}