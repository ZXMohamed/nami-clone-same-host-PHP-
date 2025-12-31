<?php

include ("../controls/storage/controller.php");
include ("../configs/headerconfig.php");
include_once ("../configs/sessionconfig.php");
include_once ("../configs/defaultLanguage.php");


$availableLanguagesJson = jsonFileFetch("../languages/availablelanguages.json");

if(is_string($availableLanguagesJson)){
    $availableLanguages = json_decode($availableLanguagesJson,true)["languages"];
}else if(is_array($availableLanguagesJson) && array_key_exists("error",$availableLanguagesJson)){
    $availableLanguages = null;
}

if ($_SERVER["REQUEST_METHOD"] == "GET") {
    
    if(array_key_exists("page", $_GET)){

        $page = htmlspecialchars($_GET['page']);

        $lang = array_key_exists("lang", $_GET)?htmlspecialchars($_GET['lang']):$defaultLanguage;
        
        $requestedPage = validatePageName($page);
        if(!$requestedPage){
            http_response_code(404);
            echo json_encode(["error"=>"Unknow Page!"]);
            die();
        }

        //$handle by availableLanguage json
        if (empty($lang) || $availableLanguages == null) {
            http_response_code(200);
            echo json_encode(getLanguage($defaultLanguage,$requestedPage));
            $_SESSION["lang"] = $defaultLanguage;
            
        } else{
            $unKnowLanguage = true;
            foreach($availableLanguages as $AL){
                if( $lang==$AL["requestName"]) {
                    http_response_code(200);
                    echo json_encode(getLanguage(strtoupper($AL["requestName"]),$requestedPage));
                    $_SESSION["lang"] = strtoupper($AL["requestName"]);
                    $unKnowLanguage = false;
                }
            }
            if($unKnowLanguage){
                http_response_code(404);
                echo json_encode(["error"=>"Unknow Language!"]);
            }
        }

    }

}

function validatePageName($page){

    if($page=="main"){return $page;}
    else if($page=="service details"){return $page;}
    else if($page=="products"){return $page;}
    else if($page=="product details"){return $page;}
    else if($page=="project details"){return $page;}
    else if($page=="marketing"){return $page;}
    else if($page=="blogs"){return $page;}
    else if($page=="portfolio"){return $page;}
    //$routes list

    return null;

}