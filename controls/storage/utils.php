<?php
    //*files extensions
    const IMAGE_EXT = ["title"=>"image","ext"=>'*.{jpg,jpeg,png,gif,webp,svg}'];
    const DOC_EXT = ["title"=>"document","ext"=>'*.{pdf}'];

    //*files checker
    function getFilesArr ($id,$path,$fileType){

        $files=[];
        $filesArr=[];
        $ext=$fileType?$fileType["ext"]:"*.*";

        $state = fileExist("../".$path);//*url //*error
        if(array_key_exists("error",$state)){
            return $state;
        } 

        if($id == "all"){
            $files = array_diff(scandir("../".$path), ['.', '..']);
        }
        else{
            $files = array_map('basename', glob("../".$path.$id.$ext, GLOB_BRACE));
        }

        foreach($files as $file){
            $fileName = explode(".",$file)[0];
            $filesArr=array_merge($filesArr, ["id-" . $fileName => [$fileType["title"] => "https://192.168.1.100:443/nami-clone-data-api".$path.$file]]);
        } 

        return $filesArr;

    }
?>