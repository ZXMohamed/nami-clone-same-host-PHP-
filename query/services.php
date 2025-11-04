<?php
include ("../controls/db/controller.php");
include ("../controls/storage/controller.php");
include ("../configs/headerconfig.php");


if ($_SERVER["REQUEST_METHOD"] == "GET") {

    $id = array_key_exists("id", $_GET)?htmlspecialchars($_GET['id']):"all";
    
    $output = [];

    if (empty($id) || $id=="all") {
        
        //$get all services data from db
        //$get all services image from storage

        $services =  getServices("all");
        $images = getServicesImage("all");

    } else if(ctype_digit($id)) {

        //$if string contain only digits
        //$get service data from db for id 
        //$get service image from storage for id

        $services =  getServices($id);
        $images = getServicesImage($id);
            
    }

    if(array_key_exists("error",$services)){
        echo json_encode($services);
        die();
    }

    foreach($services as $service){

        $service['objectives'] = json_decode($service['objectives'],true);
        
        if(array_key_exists('id-' . $service['id'],$images)){
            $new = [array_merge($service,$images['id-' . $service['id']])];
        }else{
            $new = [array_merge($service,["image"=>null])];
        }
        
        $output=array_merge($output,$new);
    }

    echo json_encode($output);
}