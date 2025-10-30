<?php
include ("../controls/db/controller.php");
include ("../controls/storage/controller.php");
include ("../configs/headerconfig.php");


if ($_SERVER["REQUEST_METHOD"] == "GET") {
    
    //$get all whysec data from db
    //$get all whysec image from storage
    
    $whySec_output = [];
    $qa_output = [];
    $output = [];
    
    //$get all whySec data from db

    $whySec_answers =  getWhySec();
    $whySecImages = getWhySecImage();
    
    foreach($whySec_answers as $answer){
        //*if not exist
        if(array_key_exists('id-' . $answer['id'],$whySecImages)){
            $new = array_merge($answer,$whySecImages['id-' . $answer['id']]);
        }else{
            $new = array_merge($answer,["image"=>null]);
        }
        
        $whySec_output=array_merge($output,$new);
    }
    
    //$get all QA data from db
    
    $qas =  getQA();
    
    foreach($qas as $qa){
        
        $new = array_merge($qa);
        
        $qa_output=array_merge($output,$new);
    }

    $output = ["whySec" => $whySec_output, "QA" => $qa_output];

    echo json_encode($output);
}