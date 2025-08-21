<?php
include ("../scripts/dbcontroll.php");
include ("../scripts/storagecontroll.php");

// header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Origin: ". $_SERVER['HTTP_ORIGIN']);
header('Content-Type: application/json; charset=utf-8');
header("Access-Control-Allow-Credentials: true");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");

if ($_SERVER["REQUEST_METHOD"] == "GET") {

    $id = array_key_exists("id", $_GET)?htmlspecialchars($_GET['id']):"all";

    if (empty($id)|| $id=="all") {
        //$get all products data from db
        //$get all products image from storage
        //$get all services badge image from storage

        $products = getproducts("all");
        $images = getproductsimage("all");
        $servicesbadgeimages = getservicesbadgeimage("all");

        $output = [];

        foreach($products as $product){

            $productservicebadges = json_decode($product['serviceBadges'],true);

            $newproductservicebadges=[];

            foreach($productservicebadges as $psb){
                $newpsb = [array_merge($psb,$servicesbadgeimages['id-' . $psb['id']])];
                $newproductservicebadges = array_merge($newproductservicebadges,$newpsb);
            }

            $product['serviceBadges'] = $newproductservicebadges;
            
            $new = ["id-" . $product['id'] => array_merge($product,$images['id-' . $product['id']])];
            
            $output=array_merge($output,$new);
            
        }

        echo json_encode($output);
        
    } else {
        //$get service data from db for id 
        //$get service image from storage for id
        //$get all services badge image from storage for product of id
        
        $products = getproducts($id);
        $images = getproductsimage($id);
        $docs = getproductsdoc($id);

        $output = [];

        foreach($products as $product){

            $productservicebadges = json_decode($product['serviceBadges'],true);
            $newproductservicebadges=[];
            foreach($productservicebadges as $psb){
                $servicesbadgeimages = getservicesbadgeimage($psb['id']);
                $newpsb = [array_merge($psb,$servicesbadgeimages['id-' . $psb['id']])];
                $newproductservicebadges = array_merge($newproductservicebadges,$newpsb);
            }
            $product['serviceBadges'] = $newproductservicebadges;

            $productfeatures = json_decode($product['features'],true);
            $product['features'] = $productfeatures;

            $productobjectives = json_decode($product['objectives'],true);
            $product['objectives'] = $productobjectives;

            $productprogramminglanguages = json_decode($product['programmingLanguages'],true);
            $product['programmingLanguages'] = $productprogramminglanguages;
            
            $new = ["id-" . $product['id'] => array_merge($product, $images['id-' . $product['id']], $docs['id-' . $product['id']])];
            
            $output=array_merge($output,$new);
            
        }

        echo json_encode($output);
    }
}