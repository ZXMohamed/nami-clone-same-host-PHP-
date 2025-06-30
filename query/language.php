<?php
include ("../scripts/storagecontroll.php");

if ($_SERVER["REQUEST_METHOD"] == "GET") {

    $id = count($_GET)==0?"en":htmlspecialchars($_GET['lang']);

    if (empty($id)|| $id=="en") {
        echo getlanguage("en");

    } else if( $id=="ar") {

        echo getlanguage("ar");
    }
}