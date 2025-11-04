<?php

    include_once ("utils.php");


    function jsonFileFetch($path){

        $errorsMsgs = errorsMsgs();
        
        if (!file_exists($path)) {
            
            http_response_code(404);
            return ['error' => $errorsMsgs["notFound-storage"]];
            
        }
        
        $jsonData = file_get_contents($path);
        
        if ($jsonData === false) {
            http_response_code(500);
            return ['error' => $errorsMsgs["unReadable"]];
        } else {
            
            return($jsonData);
        }
        
    }
    
    function fileExist($path){
        
        $errorsMsgs = errorsMsgs();

        if (file_exists($path)) {

            return ['path' => $path];

        } else {

            http_response_code(404);
            return ['error' => $errorsMsgs["notFound-storage"]];

        }

    }
?>