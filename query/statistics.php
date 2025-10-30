<?php
include ("../controls/db/controller.php");
include ("../configs/headerConfig.php");


if ($_SERVER["REQUEST_METHOD"] == "GET") {

    echo json_encode(getStatistics());
}