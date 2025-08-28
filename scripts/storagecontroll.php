<?php

//*language storage
// echo "<br>".getlanguage("ar");
function getavailablelanguages() {

    $jsonFilePath = "../languages/availablelanguages.json";
    
    if (file_exists($jsonFilePath)) {
    
        $jsonData = file_get_contents($jsonFilePath);
    
        if ($jsonData === false) {
            http_response_code(500);
            return(['error' => 'Could not read language file.']);
        } else {

            return($jsonData);
        }

    } else {

        http_response_code(404);
        return(['error' => 'Language file not found.']);

    }


}
function getlanguage($lang,$page) {
    
    switch ($lang) {
        case "EN":
            $pageLangFilePath = '../languages/'.$page.'/EN-language.json';
            $sharedLangFilePath = '../languages/shared/EN-language.json';
            break;
        case "AR":
            $pageLangFilePath = '../languages/'.$page.'/AR-language.json';
            $sharedLangFilePath = '../languages/shared/AR-language.json';
            break;
        default:
            $pageLangFilePath = '../languages/'.$page.'/EN-language.json';
            $sharedLangFilePath = '../languages/shared/EN-language.json';
            break;
    }
    
    if (file_exists($pageLangFilePath) && file_exists($sharedLangFilePath)) {
    
        $pageLangJsonData =  json_decode(file_get_contents($pageLangFilePath),true);
        $sharedLangJsonData =  json_decode(file_get_contents($sharedLangFilePath),true);

        
        if ($pageLangJsonData === false && $sharedLangJsonData === false) {
            http_response_code(500);
            return(['error' => 'Could not read language file.']);
        } else {
            $jsonData = array_merge($sharedLangJsonData,$pageLangJsonData);
            
            return($jsonData);
        }

    } else {

        http_response_code(404);
        return(['error' => 'Language file not found.']);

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
            return(['error' => 'Could not read social file.']);
        } else {

            return($jsonData);
        }

    } else {

        http_response_code(404);
        return(['error' => 'social file not found.']);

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

//*companyfile storage
// echo "<br>".getcompanyfile();
function getcompanyfile() {
    
    $pdf = '/storage/companyfile/docs/GgRwfmRFyX1725454186.pdf';
    
    if (file_exists("..".$pdf)) {

        return(['url' => "https://192.168.1.100:443/nami-clone-data-api".$pdf]);

    } else {

        http_response_code(404);
        return(['error' => 'location file not found.']);

    }


}

//*servicesimage storage
// echo "<br>".getservicesimage("all");
function getservicesimage($id) {

    $path='/storage/services/images/';
    $images=[];
    $imagesarr=[];
    $type = ".svg";

    if($id=="all"){

        $images = array_diff(scandir("../".$path), ['.', '..']);

    }else if(file_exists("../".$path.$id.$type)){

        $images = [$id.$type];

    }else{

        http_response_code(404);
        $imagesarr=array_merge($imagesarr,["id-" . $id => ['error' => 'image file not found.']]);

    }

    foreach($images as $img){

        $imagesarr=array_merge($imagesarr,["id-" . explode(".",$img)[0] => ['image' => "https://192.168.1.100:443/nami-clone-data-api".$path.$img]]);

    }    

    return($imagesarr);

}
//*whysecimage storage
// echo "<br>".getwhysecimage();
function getwhysecimage() {

    $path='/storage/whysec/images/';
    $images=[];
    $imagesarr=[];

    $images = array_diff(scandir("../".$path), ['.', '..']);

    foreach($images as $img){

        if (file_exists("../".$path.$img)) {
            $imagesarr=array_merge($imagesarr,["id-" . explode(".",$img)[0] =>['image' =>"https://192.168.1.100:443/nami-clone-data-api".$path.$img]]);
            
        } else {
            
            http_response_code(404);
            $imagesarr=array_merge($imagesarr,["id-" . explode(".",$img)[0] =>['error' => 'image file not found.']]);
    
        }

    }    

    return($imagesarr);

}

//*productsimage storage
// echo "<br>".getproductsimage("all");
function getproductsimage($id) {

    $path='/storage/products/images/';
    $images=[];
    $imagesarr=[];
    $type = ".webp";

    if($id=="all"){
        $images = array_map('basename', glob("../".$path . '/*', GLOB_ONLYDIR));
    }else{
        $images = [$id];
    }

    foreach($images as $img){

        if (file_exists("../".$path.$img."/".$img.$type)) {

            $imagesarr=array_merge($imagesarr,["id-" . $img =>['image' => "https://192.168.1.100:443/nami-clone-data-api".$path.$img."/".$img.$type]]);
            
        } else {
            
            http_response_code(404);
            $imagesarr=array_merge($imagesarr,["id-" . $img =>['error' => 'image file not found.']]);
    
        }

    }    

    return($imagesarr);

    //! product file ###########--

}

//*productsimage storage
// echo "<br>".getproductsimage("all");
function getproductsdoc($id) {

    $path='/storage/products/docs/';
    $docs=[];
    $docsarr=[];
    $type = ".pdf";

    if($id=="all"){
        $docs = array_map('basename', glob("../".$path . '/*', GLOB_ONLYDIR));
    }else{
        $docs = [$id];
    }

    foreach($docs as $doc){

        if (file_exists("../".$path.$doc."/".$doc.$type)) {

            $docsarr=array_merge($docsarr,["id-" . $doc =>['document' => "https://192.168.1.100:443/nami-clone-data-api".$path.$doc."/".$doc.$type]]);
            
        } else {
            
            http_response_code(404);
            $docsarr=array_merge($docsarr,["id-" . $doc =>['error' => 'document file not found.']]);
    
        }

    }    

    return($docsarr);

    //! product file ###########--

}

//*projectsimage storage
// echo "<br>".getprojectsimage("all");
function getprojectsimage($id, $attach=false) {

    $path='/storage/projects/images/';
    $images=[];
    $imagesarr=[];
    $type = ".webp";
    $images=[$id];
    foreach($images as $img){

        if (file_exists("../".$path.$img."/".$img.$type)) {

            $imagesarr=array_merge($imagesarr,["id-" . $img =>['image' => "https://192.168.1.100:443/nami-clone-data-api".$path.$img."/".$img.$type]]);
            
        } else {
            
            // http_response_code(404);
            $imagesarr=array_merge($imagesarr,["id-" . $img =>['error' => 'image file not found.']]);
    
        }

    }   
    
    //get gallery
    $gallerypath='../storage/projects/images/'.$id."/gallery";
    if ($attach && is_dir($gallerypath)) {

        $gallery_path='/storage/projects/images/'.$id."/gallery";
        $gallery_type = '.webp';
        $gallery_imagesarr = [];
    
        $pattern = "{$gallerypath}/*{$gallery_type}";
        // Use glob() to find files matching the pattern and merge them into the array
        $foundImages = glob($pattern);
        if ($foundImages) {

            $imageNames = array_map('basename', $foundImages);

            $gallery_imagesarr = $imageNames;
            $gallery=[];

            foreach($gallery_imagesarr as $img){

                if (file_exists("..".$gallery_path."/".$img)) {

                    $gallery=array_merge($gallery,["https://192.168.1.100:443/nami-clone-data-api".$gallery_path."/".$img]);
                    
                } else {
                    
                    // http_response_code(404);
                    $gallery=array_merge($gallery,['image file not found.']);
            
                }
            }
            $imagesarr["id-" . $id]=array_merge($imagesarr["id-" . $id],['gallery' => $gallery]);
        } 
        
    }


    //get screens
    $screenspath='../storage/projects/images/'.$id."/screens";
    if ($attach && is_dir($screenspath)) {

        $screens_path='/storage/projects/images/'.$id."/screens";
        $screens_type = '.webp';
        $screens_imagesarr = [];
    
        $pattern = "{$screenspath}/*{$screens_type}";
        // Use glob() to find files matching the pattern and merge them into the array
        $foundImages = glob($pattern);
        if ($foundImages) {

            $imageNames = array_map('basename', $foundImages);

            $screens_imagesarr = $imageNames;
            $screens=[];

            foreach($screens_imagesarr as $img){

                if (file_exists("..".$screens_path."/".$img)) {

                    $screens=array_merge($screens,["https://192.168.1.100:443/nami-clone-data-api".$screens_path."/".$img]);
                    
                } else {
                    
                    // http_response_code(404);
                    $screens=array_merge($screens,['image file not found.']);
            
                }
            }
            $imagesarr["id-" . $id]=array_merge($imagesarr["id-" . $id],['screens' => $screens]);
        } 
        
    }

    return($imagesarr);

}

//*servicesbadgeimage storage
// echo "<br>".getservicesbadgeimage("all");
function getservicesbadgeimage($id) {

    $path='/storage/servicebadge/images/';
    $images=[];
    $imagesarr=[];
    $type = ".svg";


    if($id=="all"){
        $images = array_diff(scandir("../".$path), ['.', '..']);
    }else if(file_exists("../".$path.$id.$type)){
        $images = [$id.$type];
    }else {

        http_response_code(404);
        $imagesarr=array_merge($imagesarr,["id-" . $id =>['error' => 'image file not found.']]);
    
    }

    foreach($images as $img){

        $imagesarr=array_merge($imagesarr,["id-" . explode(".",$img)[0] =>['image' => "https://192.168.1.100:443/nami-clone-data-api".$path.$img]]);

    }    

    return($imagesarr);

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