<?php


include ("../scripts/storagecontroll.php");

// header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Origin: ". $_SERVER['HTTP_ORIGIN']);// echo $_SERVER['HTTP_ORIGIN'];
header('Content-Type: application/json; charset=utf-8');
header("Access-Control-Allow-Credentials: true");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");

ini_set("session.cookie_samesite","None");
ini_set("session.cookie_secure",'1');
ini_set("session.cookie_httponly",'1');
// ini_set("session.use_strict_mode",'1');

session_start(
    
    //  'cookie_lifetime' => 86400,
    // 'read_and_close'  => false


);

//$handle by availablelanguage json
$EN = "EN";
$AR = "AR";

if ($_SERVER["REQUEST_METHOD"] == "GET") {
    
    if(array_key_exists("page", $_GET)){

        $page = htmlspecialchars($_GET['page']);

        $lang = array_key_exists("lang", $_GET)?htmlspecialchars($_GET['lang']):$EN;
        
        //$handle by availablelanguage json
        if (empty($lang)|| $lang==$EN) {
    
            echo json_encode(getlanguage($EN,getpagename($page)));
            
            $_SESSION["lang"] = $EN;
    
    
        } else if( $lang==$AR) {
    
            echo json_encode(getlanguage($AR,getpagename($page)));
            
            $_SESSION["lang"] = $AR;
    
    
        }

    }

}

function getpagename($page){

    if($page=="main"){return $page;}
    else if($page=="services"){return $page;}
    else if($page=="products"){return $page;}
    else if($page=="productdetails"){return $page;}
    else if($page=="projectdetails"){return $page;}
    else if($page=="marketing"){return $page;}
    else if($page=="blogs"){return $page;}
    //$routes list

    return "main";

}