<?php

//*language storage
// echo "<br>".getlanguage("ar");
function getlanguage($lang) {
    
    switch (strtolower($lang)) {
        case "en":
            $jsonFilePath = '../languages/EN.json';
            break;
        case "ar":
            $jsonFilePath = '../languages/AR.json';
            break;
        default:
            $jsonFilePath = '../languages/EN.json';
            break;
    }
    
    if (file_exists($jsonFilePath)) {
    
        $jsonData = file_get_contents($jsonFilePath);
    
        if ($jsonData === false) {
            http_response_code(500);
            return(json_encode(['error' => 'Could not read language file.']));
        } else {

            return($jsonData);
        }

    } else {

        http_response_code(404);
        return(json_encode(['error' => 'Language file not found.']));

    }


}

//*social storage
// echo "<br>".getsocial();
function getsocial() {
    
    $jsonFilePath = '../json/social.json';
    
    if (file_exists($jsonFilePath)) {
    
        $jsonData = file_get_contents($jsonFilePath);
    
        if ($jsonData === false) {
            http_response_code(500);
            return(json_encode(['error' => 'Could not read social file.']));
        } else {

            return($jsonData);
        }

    } else {

        http_response_code(404);
        return(json_encode(['error' => 'social file not found.']));

    }


}

//*location storage
// echo "<br>".getlocation();
function getlocation() {
    
    $jsonFilePath = '../json/location.json';
    
    if (file_exists($jsonFilePath)) {
    
        $jsonData = file_get_contents($jsonFilePath);
    
        if ($jsonData === false) {
            http_response_code(500);
            return(json_encode(['error' => 'Could not read location file.']));
        } else {

            return($jsonData);
        }

    } else {

        http_response_code(404);
        return(json_encode(['error' => 'location file not found.']));

    }


}

//*servicesimage storage
// echo "<br>".getservicesimage("all");
function getservicesimage($id) {

    $path='../storage/services/images/';
    $images=[];
    $imagesarr=[];

    if($id=="all"){
        $images = array_diff(scandir($path), ['.', '..']);
    }else{
        $images = [$id.'.svg'];
    }

    foreach($images as $img){

        if (file_exists($path.$img)) {
            $imagesarr=array_merge($imagesarr,[explode(".",$img)[0] =>['image' => $path.$img]]);
            
        } else {
            
            http_response_code(404);
            $imagesarr=array_merge($imagesarr,[explode(".",$img)[0] =>['error' => 'image file not found.']]);
    
        }

    }    

    return(json_encode($imagesarr));

}
//*whysecimage storage
// echo "<br>".getwhysecimage();
function getwhysecimage() {

    $path='../storage/whysec/images/';
    $images=[];
    $imagesarr=[];

    $images = array_diff(scandir($path), ['.', '..']);

    foreach($images as $img){

        if (file_exists($path.$img)) {
            $imagesarr=array_merge($imagesarr,[explode(".",$img)[0] =>['image' => $path.$img]]);
            
        } else {
            
            http_response_code(404);
            $imagesarr=array_merge($imagesarr,[explode(".",$img)[0] =>['error' => 'image file not found.']]);
    
        }

    }    

    return(json_encode($imagesarr));

}

//*productsimage storage
// echo "<br>".getproductsimage("all");
function getproductsimage($id) {

    $path='../storage/products/images/';
    $images=[];
    $imagesarr=[];

    if($id=="all"){
        $images = array_map('basename', glob($path . '/*', GLOB_ONLYDIR));
    }else{
        $images = [$id];
    }

    foreach($images as $img){

        if (file_exists($path.$img."/".$img.".webp")) {
            $imagesarr=array_merge($imagesarr,[$img =>['image' => $path.$img."/".$img.".webp"]]);
            
        } else {
            
            http_response_code(404);
            $imagesarr=array_merge($imagesarr,[$img =>['error' => 'image file not found.']]);
    
        }

    }    

    return(json_encode($imagesarr));

}

//*servicesbadgeimage storage
// echo "<br>".getservicesbadgeimage("all");
function getservicesbadgeimage($id) {

    $path='../storage/servicebadge/images/';
    $images=[];
    $imagesarr=[];

    if($id=="all"){
        $images = array_diff(scandir($path), ['.', '..']);
    }else{
        $images = [$id.'.svg'];
    }

    foreach($images as $img){

        if (file_exists($path.$img)) {
            $imagesarr=array_merge($imagesarr,[explode(".",$img)[0] =>['image' => $path.$img]]);
            
        } else {
            
            http_response_code(404);
            $imagesarr=array_merge($imagesarr,[explode(".",$img)[0] =>['error' => 'image file not found.']]);
    
        }

    }    

    return(json_encode($imagesarr));

}

//*countryimage storage
// echo "<br>".getcountryimage("all");
function getcountryimage($id) {

    $path='../storage/country/images/';
    $images=[];
    $imagesarr=[];

    if($id=="all"){
        $images = array_diff(scandir($path), ['.', '..']);
    }else{
        $images = [$id.'.svg'];
    }

    foreach($images as $img){

        if (file_exists($path.$img)) {
            $imagesarr=array_merge($imagesarr,[explode(".",$img)[0] =>['image' => $path.$img]]);
            
        } else {
            
            http_response_code(404);
            $imagesarr=array_merge($imagesarr,[explode(".",$img)[0] =>['error' => 'image file not found.']]);
    
        }

    }    

    return(json_encode($imagesarr));

}


?>