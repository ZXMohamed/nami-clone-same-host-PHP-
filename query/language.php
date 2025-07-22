<?php
include ("../scripts/storagecontroll.php");

header("Access-Control-Allow-Origin: *");
// header("Access-Control-Allow-Origin: ". $_SERVER['HTTP_ORIGIN']);
header('Content-Type: application/json; charset=utf-8');
header("Access-Control-Allow-Credentials: true");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");

session_start([
     'cookie_lifetime' => 86400,
    'read_and_close'  => false
]);

//$handle by availablelanguage json
$EN = "EN";
$AR = "AR";

if ($_SERVER["REQUEST_METHOD"] == "GET") {
    
    if(array_key_exists("page", $_GET)){

        $page = htmlspecialchars($_GET['page']);

        $lang = array_key_exists("lang", $_GET)?htmlspecialchars($_GET['lang']):$EN;
        
        //$handle by availablelanguage json
        if (empty($lang)|| $lang==$EN) {
    
            echo getlanguage($EN,getpagename($page));
            
            $_SESSION["lang"] = $EN;
    
    
        } else if( $lang==$AR) {
    
            echo getlanguage($AR,getpagename($page));
            
            $_SESSION["lang"] = $AR;
    
    
        }

    }

}

function getpagename($page){

    if($page=="main"){return $page;}
    //$routes list

    return "main";

}