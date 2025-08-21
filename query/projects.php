<?php
include ("../scripts/dbcontroll.php");
include ("../scripts/storagecontroll.php");

// header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Origin: ". $_SERVER['HTTP_ORIGIN']);//echo $_SERVER['REMOTE_ADDR'];
header('Content-Type: application/json; charset=utf-8');
header("Access-Control-Allow-Credentials: true");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");

if ($_SERVER["REQUEST_METHOD"] == "GET") {

    
    if ( array_key_exists("id", $_GET) && empty($_GET['id']) ) {
        //$get project data from db
        //$get project image from storage

        $id = htmlspecialchars($_GET['id']);

        // $projects = getprojects($id);
        // $images = getprojectsimage($id);

        $output = [];

        //$

        echo json_encode($output);
        
    } else if( array_key_exists("cat", $_GET) && !empty($_GET['cat']) && array_key_exists("count", $_GET) && !empty($_GET['count']) ) {
        //$get all project data from db
        //$get all project image from storage

        $cat = htmlspecialchars($_GET['cat']);
        $count = htmlspecialchars($_GET['count']);

        
        $projects = getprojectsbycat($cat,$count);
        
        $output = [];
        
        foreach($projects as $project){
            
            $images = getprojectsimage($project["id"]);
            
            $new = ["id-" . $project['id'] => array_merge($project,$images['id-' . $project['id']])];
            
            $output=array_merge($output,$new);
            
        }

        echo json_encode($output);
    }

}