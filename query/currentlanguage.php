<?php

include ("../controls/storage/controller.php");
include ("../configs/headerConfig.php");
include ("../configs/sessionConfig.php");


if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    if(array_key_exists("lang", $_POST)){

        $lang = htmlspecialchars($_POST['lang']);
            
        $_SESSION["lang"] = $lang;
    
    }

}