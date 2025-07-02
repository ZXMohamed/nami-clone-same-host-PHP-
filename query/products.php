<?php
include ("../scripts/dbcontroll.php");
include ("../scripts/storagecontroll.php");

header("Access-Control-Allow-Origin: *");

if ($_SERVER["REQUEST_METHOD"] == "GET") {

    $id = count($_GET)==0?"all":htmlspecialchars($_GET['id']);

    if (empty($id)|| $id=="all") {
        //$get all products data from db
        //$get all products image from storage
        //$get all services badge image from storage

        $products = getproducts("all");
        $images = getproductsimage("all");
        $servicesbadgeimages = getservicesbadgeimage("all");

        $output = [];

        foreach($products as $product){

            $productservicebadges = json_decode($product['servicebadges'],true);

            $newproductservicebadges=[];

            foreach($productservicebadges as $psb){
                $newpsb = [array_merge($psb,$servicesbadgeimages['id-' . $psb['id']])];
                $newproductservicebadges = array_merge($newproductservicebadges,$newpsb);
            }

            $product['servicebadges'] = $newproductservicebadges;
            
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

        $output = [];

        foreach($products as $product){

            $productservicebadges = json_decode($product['servicebadges'],true);

            $newproductservicebadges=[];

            foreach($productservicebadges as $psb){
                $servicesbadgeimages = getservicesbadgeimage($psb['id']);
                $newpsb = [array_merge($psb,$servicesbadgeimages['id-' . $psb['id']])];
                $newproductservicebadges = array_merge($newproductservicebadges,$newpsb);
            }

            $product['servicebadges'] = $newproductservicebadges;
            
            $new = ["id-" . $product['id'] => array_merge($product,$images['id-' . $product['id']])];
            
            $output=array_merge($output,$new);
            
        }

        echo json_encode($output);
    }
}