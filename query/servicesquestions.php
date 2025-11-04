<?php
include ("../controls/db/controller.php");
include ("../controls/storage/controller.php");
include ("../configs/headerconfig.php");


if ($_SERVER["REQUEST_METHOD"] == "GET") {
    
    //$get all whysec data from db
    //$get all whysec image from storage
    
    $whySec_output = [];
    $QA_output = [];
    $whySec_error = false;
    $QA_error =  false;
    $output = [];
    
    //$get all whySec data from db

    $whySec_answers =  getWhySec();

    if(array_key_exists("error",$whySec_answers)){
        $whySec_output=$whySec_answers;
        $whySec_error = true;
    }else{

        $whySecImages = getWhySecImage();
        
        foreach($whySec_answers as $answer){
            //*if not exist
            if(array_key_exists('id-' . $answer['id'],$whySecImages)){
                $new = [array_merge($answer,$whySecImages['id-' . $answer['id']])];
            }else{
                $new = [array_merge($answer,["image"=>null])];
            }
            
            $whySec_output=array_merge($output,$new);
        }
    }


    //$get all QA data from db
    
    $qas =  getQA();
    
    if(array_key_exists("error",$qas)){
        $QA_output=$qas;
        $QA_error=true;
    }else{
        
        foreach($qas as $qa){
            
            $new = [array_merge($qa)];
            
            $QA_output=array_merge($output,$new);
        }
    }

    if( $whySec_error && $QA_error ){
        http_response_code(404);
    }else{
        http_response_code(200);
    }

    $output = ["whySec" => $whySec_output, "whySecError" => $whySec_error, "QA" => $QA_output, "QAError" => $QA_error];

    echo json_encode($output);
}