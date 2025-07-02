<?php
include ("../scripts/dbcontroll.php");
include ("../scripts/storagecontroll.php");

header("Access-Control-Allow-Origin: *");

if ($_SERVER["REQUEST_METHOD"] == "GET") {

    $id = count($_GET)==0?"all":htmlspecialchars($_GET['id']);

    if (empty($id) || $id=="all") {
        
        //$get all services data from db
        //$get all services image from storage

        $services =  getservices("all");
        $images = getservicesimage("all");

        $output = [];

        foreach($services as $service){

            $service['objectives'] = json_decode($service['objectives'],true);
            
            $new = ["id-" . $service['id'] => array_merge($service,$images['id-' . $service['id']])];
            
            $output=array_merge($output,$new);
            
        }

        echo json_encode($output);

    } else {

        //$if string contain only digits
        //$get service data from db for id 
        //$get service image from storage for id

        if(ctype_digit($id)){

            $services =  getservices($id);
            $images = getservicesimage($id);

            $output = [];

            foreach($services as $service){

                $service['objectives'] = json_decode($service['objectives'],true);
                
                $new = ["id-" . $service['id'] => array_merge($service,$images['id-' . $service['id']])];
                
                $output=array_merge($output,$new);
            }
            
            //$get all whysec data from db
            //$get all QA data from db
            //$get all whysec image from storage
            
            //! $output=array_merge($output,$new);

            echo json_encode($output);

        }
    }
}