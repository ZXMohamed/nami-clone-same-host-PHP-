<?php

include ("../scripts/dbcontroll.php");
include ("../scripts/storagecontroll.php");

if ($_SERVER["REQUEST_METHOD"] == "GET") {
    echo "success";
}

//   $name = htmlspecialchars($_POST['fname']);
//   if (empty($name)) {
//     echo "Name is empty";
//   } else {
//     echo $name;
//   }