<?php
include ("../controls/storage/controller.php");
include ("../configs/headerconfig.php");

if ($_SERVER["REQUEST_METHOD"] == "GET") {

    echo json_encode(getCompanyFile());
}