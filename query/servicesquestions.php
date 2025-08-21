<?php
include ("../scripts/dbcontroll.php");
include ("../scripts/storagecontroll.php");

header('Content-Type: application/json; charset=utf-8');
header("Access-Control-Allow-Origin: " . $_SERVER['HTTP_ORIGIN']);
header("Access-Control-Allow-Credentials: true");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");

if ($_SERVER["REQUEST_METHOD"] == "GET") {
    
    //$get all whysec data from db
    //$get all whysec image from storage
    
    $whysec_output = [];
    $qa_output = [];
    $output = [];
    
    $whysec_answers =  getwhysec();
    $whysecimages = getwhysecimage();
    
    foreach($whysec_answers as $answer){
        
        $new = ["id-" . $answer['id'] => array_merge($answer,$whysecimages['id-' . $answer['id']])];
        
        $whysec_output=array_merge($output,$new);
    }

    //$get all QA data from db

    $qas =  getQA();

    foreach($qas as $qa){
        
        $new = ["id-" . $qa['id'] => array_merge($qa)];
        
        $qa_output=array_merge($output,$new);
    }

    $output = ["whySec" => $whysec_output, "QA" => $qa_output];

    echo json_encode($output);
}