<?php
include ("../controls/db/controller.php");
include ("../controls/storage/controller.php");
include ("../configs/headerconfig.php");


if ($_SERVER["REQUEST_METHOD"] == "GET") {

    $id = array_key_exists("id", $_GET)?htmlspecialchars($_GET['id']):"all";

    if (empty($id)|| $id=="all") {
        //$get all products data from db
        //$get all products image from storage
        //$get all services badge image from storage

        $products = getProducts("all");
        if(array_key_exists("error",$products)){
            echo json_encode($products);
            die();
        }

        $images = getProductsImage("all");
        $servicesBadgeImages = getServicesBadgeImage("all");

        $output = [];

        foreach($products as $product){

            $productServiceBadges = json_decode($product['serviceBadges'],true);

            $newProductServiceBadges=[];

            foreach($productServiceBadges as $psb){

                if(array_key_exists('id-' . $psb['id'],$servicesBadgeImages)){
                    $newPSB = [array_merge($psb,$servicesBadgeImages['id-' . $psb['id']])];
                }
                else{
                    $newPSB = [array_merge($psb,["image"=>null])];
                }

                $newProductServiceBadges = array_merge($newProductServiceBadges,$newPSB);
            
            }

            $product['serviceBadges'] = $newProductServiceBadges;
            
            //$new = ["id-" . $product['id'] => array_merge($product,$images['id-' . $product['id']])];
            if(array_key_exists('id-' . $product['id'],$images)){
                $new = [array_merge($product,$images['id-' . $product['id']])];
            }else{
                $new = [array_merge($product,["image"=>null])];
            }
            
            $output=array_merge($output,$new);
            
        }

        echo json_encode($output);
        
    } else {
        //$get service data from db for id 
        //$get service image from storage for id
        //$get all services badge image from storage for product of id
        
        $products = getProducts($id);
        if(array_key_exists("error",$products)){
            echo json_encode($products);
            die();
        }

        $images = getProductsImage($id);
        $docs = getProductsDoc($id);

        $output = [];

        foreach($products as $product){

            $productServiceBadges = json_decode($product['serviceBadges'],true);

            $newProductServiceBadges=[];

            if($productServiceBadges){                
                foreach($productServiceBadges as $psb){
    
                    $servicesBadgeImages = getServicesBadgeImage($psb['id']);
    
                    if(array_key_exists('id-' . $psb['id'],$servicesBadgeImages)){
                        $newPSB = [array_merge($psb,$servicesBadgeImages['id-' . $psb['id']])];
                    }
                    else{
                        $newPSB = [array_merge($psb,["image"=>null])];
                    }
    
                    $newProductServiceBadges = array_merge($newProductServiceBadges,$newPSB);
    
                }
            }

            $product['serviceBadges'] = $newProductServiceBadges;

            $productFeatures = json_decode($product['features'],true);
            $product['features'] = $productFeatures;

            $productObjectives = json_decode($product['objectives'],true);
            $product['objectives'] = $productObjectives;

            $productProgrammingLanguages = json_decode($product['programmingLanguages'],true);
            $product['programmingLanguages'] = $productProgrammingLanguages;
            
            //$new = ["id-" . $product['id'] => array_merge($product, $images['id-' . $product['id']], $docs['id-' . $product['id']])];
            $image = [];
            if(array_key_exists('id-' . $product['id'],$images)){
                $image = $images['id-' . $product['id']];
            }else{
                $image = ["image"=>null];
            }

            $doc = [];
            if(array_key_exists('id-' . $product['id'],$docs)){
                $doc = $docs['id-' . $product['id']];
            }else{
                $doc = ["document"=>null];
            }

            $new = array_merge($product, $image, $doc);
            
            $output=array_merge($output,$new);
            
        }

        echo json_encode($output);
    }
}