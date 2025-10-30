<?php
    function jsonFileFetch($path){

        if (!file_exists($path)) {
        
            http_response_code(404);
            return ['error' => 'File Not Found!'];
            
        }

        $jsonData = file_get_contents($path);
    
        if ($jsonData === false) {
            http_response_code(500);
            return ['error' => 'Could Not Read File!'];
        } else {

            return($jsonData);
        }

    }

    function fileExist($path){

        if (file_exists($path)) {

            return ['path' => $path];

        } else {

            http_response_code(404);
            return ['error' => 'File Not Found!'];

        }

    }
?>