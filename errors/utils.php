<?php

    include_once ("../configs/defaultLanguage.php");

    $defaultErrorsMsgs = [
        "notFound-db"=>"Data Not Found!",
        "notFound-storage"=>"File Not Found!",
        "unReadable"=>"Could Not Read File!"
    ];

    $language = array_key_exists("lang",$_SESSION) ? strtoupper($_SESSION["lang"]) : strtoupper($defaultLanguage);
    
    function errorsMsgs(){

        global $defaultErrorsMsgs, $language;

        $path="../languages/responsemsgs/".$language."-language.json";
        
        if(file_exists($path)){
        
            $state = file_get_contents($path);
        
            if($state != false){
        
                $errorsMsgs = json_decode($state,true);
        
            }else{
        
                //*use default
        
                $errorsMsgs=$defaultErrorsMsgs;
        
            }
        
        }else{
        
            //*use default
        
            $errorsMsgs=$defaultErrorsMsgs;
        
        }

        return $errorsMsgs;
    
    }
?>