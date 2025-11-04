<?php

    include_once("../configs/sessionconfig.php");
    include_once("../errors/storageerrors.php");
    include("locations.php");
    include("utils.php");


    //*language storage
    // echo "<br>".getlanguage("ar");
    function getAvailableLanguages() {

        $jsonFilePath = AVAILABLE_LANGUAGES_FILE_PATH;
        $state = jsonFileFetch($jsonFilePath);
        if(is_string($state))
            return $state;
        elseif(is_array($state) && array_key_exists("error",$state))
            return json_encode($state);
    
    }
    function getLanguage($lang,$page) {
        
        $pageLangJson = pageLangFilePath($lang, $page);
        $sharedLangJson = sharedLangFilePath($lang);

        $pageLangJsonState = jsonFileFetch($pageLangJson);
        $sharedLangJsonState = jsonFileFetch($sharedLangJson);

        if(is_string($pageLangJsonState) && is_string($sharedLangJsonState)){
            $pageLangJsonDataToObject =  json_decode($pageLangJsonState, true);
            $sharedLangJsonDataToObject =  json_decode($sharedLangJsonState, true);
            return array_merge_recursive($sharedLangJsonDataToObject,$pageLangJsonDataToObject);
        }
        elseif((is_array($pageLangJsonState) && array_key_exists("error",$pageLangJsonState))){
            return $pageLangJsonState;
        }
        elseif((is_array($sharedLangJsonState) && array_key_exists("error",$sharedLangJsonState))){
            return $sharedLangJsonState;
        }
        elseif((is_array($pageLangJsonState) && array_key_exists("error",$pageLangJsonState)) &&
                (is_array($sharedLangJsonState) && array_key_exists("error",$sharedLangJsonState))){
            return array_merge_recursive($pageLangJsonState,$sharedLangJsonState);
        }

    }

    //*social storage
    // echo "<br>".getsocial();
    function getSocial() {
        
        $jsonFilePath = SOCIAL_FILE_PATH;
        $state = jsonFileFetch($jsonFilePath);
        if(is_string($state))
            return $state;
        elseif(is_array($state) && array_key_exists("error",$state))
            return json_encode($state);

    }

    //*location storage
    // echo "<br>".getlocation();
    function getLocation() {
        
        $jsonFilePath = LOCATION_FILE_PATH;
        $state = jsonFileFetch($jsonFilePath);
        if(is_string($state))
            return $state;
        elseif(is_array($state) && array_key_exists("error",$state))
            return json_encode($state);

    }

    //*companyfile storage
    // echo "<br>".getcompanyfile();
    function getCompanyFile() {
        
        $pdf = COMPANY_PDF_FILE_PATH;

        $state=fileExist("..".$pdf);

        if(array_key_exists("path",$state))
            return ["url"=>"https://192.168.1.100:443/nami-clone-data-api".$pdf];
        elseif(array_key_exists("error",$state))
            return $state;

    }

    //*servicesimage storage
    // echo "<br>".getservicesimage("all");
    function getServicesImage($id) {

        return getFilesArr($id,SERVICES_IMAGES_PATH,IMAGE_EXT);
        
    }
    //*whysecimage storage
    // echo "<br>".getwhysecimage();
    function getWhySecImage() {
        
        return getFilesArr("all",WHY_SEC_IMAGES_PATH,IMAGE_EXT);
    }

    //*productsimage storage
    // echo "<br>".getproductsimage("all");
    function getProductsImage($id) {

        $imagesArr=[];
        
        if($id=="all"){
            $folders = array_map('basename', glob("../".PRODUCTS_IMAGES_PATH . '/*', GLOB_ONLYDIR));
            foreach($folders as $folder){
                $images=getFilesArr($id,PRODUCTS_IMAGES_PATH.$folder."/",IMAGE_EXT);
                $imagesArr=array_merge($imagesArr,$images);
            }
            return $imagesArr;
        }else{
            return getFilesArr($id,PRODUCTS_IMAGES_PATH.$id."/",IMAGE_EXT);
        }
        
    }

    //*productsimage storage
    // echo "<br>".getproductsimage("all");
    function getProductsDoc($id) {
        
        $docsArr=[];
        
        if($id=="all"){
            $folders = array_map('basename', glob("../".PRODUCTS_DOCS_PATH . '/*', GLOB_ONLYDIR));
            foreach($folders as $folder){
                $docs=getFilesArr($id,PRODUCTS_DOCS_PATH.$folder."/",DOC_EXT);
                $docsArr=array_merge($docsArr,$docs);
            }
            return $docsArr;
        }else{
            return getFilesArr($id,PRODUCTS_DOCS_PATH.$id."/",DOC_EXT);
        }

    }

    //*projectsimage storage
    // echo "<br>".getprojectsimage("all");
    function getProjectsImage($id, $attach=false) {

        $imagesArr=[];
        
        if($id=="all"){
            $folders = array_map('basename', glob("../".PROJECTS_IMAGES_PATH . '/*', GLOB_ONLYDIR));
            foreach($folders as $folder){
                $images=getFilesArr($id,PROJECTS_IMAGES_PATH.$folder."/",IMAGE_EXT);
                $imagesArr=array_merge($imagesArr,$images);
            }
            return $imagesArr;
        }else{
            $imagesArr = getFilesArr($id,PROJECTS_IMAGES_PATH.$id."/",IMAGE_EXT);
        }

        
        //get gallery
        $gallery_path=projectsGalleryFilePath($id);
        if ($attach && is_dir("..".$gallery_path)) {

            $gallery_type = IMAGE_EXT["ext"];
            $gallery_imagesArr = [];
        
            $pattern = "..".$gallery_path."/".$gallery_type;
            // Use glob() to find files matching the pattern and merge them into the array
            $foundImages = glob($pattern,GLOB_BRACE);
            if ($foundImages) {

                $imageNames = array_map('basename', $foundImages);

                $gallery_imagesArr = $imageNames;
                $gallery=[];

                foreach($gallery_imagesArr as $img){

                    if (file_exists("..".$gallery_path."/".$img)) {

                        $gallery=array_merge($gallery,["https://192.168.1.100:443/nami-clone-data-api".$gallery_path."/".$img]);
                        
                    } else {
                        
                        // http_response_code(404);
                        $gallery=array_merge($gallery,['image file not found.']);
                
                    }
                }

                if(!empty($imagesArr)){

                    $imagesArr["id-" . $id]=array_merge($imagesArr["id-" . $id],['gallery' => $gallery]);

                }
                else{

                    $imagesArr["id-" . $id]=array_merge(["image"=>null],['gallery' => $gallery]);

                }
            }
            
        }


        //get screens
        $screens_path=projectsScreensFilePath($id);
        if ($attach && is_dir("..".$screens_path)) {

            $screens_type = IMAGE_EXT["ext"];
            $screens_imagesArr = [];
        
            $pattern = "..".$screens_path."/".$screens_type;
            // Use glob() to find files matching the pattern and merge them into the array
            $foundImages = glob($pattern,GLOB_BRACE);
            if ($foundImages) {

                $imageNames = array_map('basename', $foundImages);

                $screens_imagesArr = $imageNames;
                $screens=[];

                foreach($screens_imagesArr as $img){

                    if (file_exists("..".$screens_path."/".$img)) {

                        $screens=array_merge($screens,["https://192.168.1.100:443/nami-clone-data-api".$screens_path."/".$img]);
                        
                    } else {
                        
                        // http_response_code(404);
                        $screens=array_merge($screens,['image file not found.']);
                
                    }
                }
                if(!empty($imagesArr)){

                    $imagesArr["id-" . $id]=array_merge($imagesArr["id-" . $id],['screens' => $screens]);
                    
                }else{
    
                    $imagesArr["id-" . $id]=array_merge(["image"=>null],['screens' => $screens]);
                
                }
            } 
            
        }

        return($imagesArr);

    }

    //*servicesbadgeimage storage
    // echo "<br>".getservicesbadgeimage("all");
    function getServicesBadgeImage($id) {

        return getFilesArr($id,SERVICES_BADGE_IMAGES_PATH,IMAGE_EXT);
    }

    //*countryimage storage
    // echo "<br>".getcountryimage("all");
    function getCountryImage($id) {

        return getFilesArr($id,COUNTRY_IMAGES_PATH,IMAGE_EXT);
    }


?>