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

    
    if ( array_key_exists("id", $_GET) && !empty($_GET['id']) ) {
        //$get project data from db
        //$get project image from storage

        $id = htmlspecialchars($_GET['id']);

        $projects = getprojectbyid($id);
        // $images = getprojectsimage($id);

        $output = [];

        foreach($projects as $project){
            
            $images = getprojectsimage($project["id"],true);

            $projectservicebadges = json_decode($project['serviceBadges'],true);
            $newprojectservicebadges=[];
            foreach($projectservicebadges as $psb){
                $servicesbadgeimages = getservicesbadgeimage($psb['id']);
                $newpsb = [array_merge($psb,$servicesbadgeimages['id-' . $psb['id']])];
                $newprojectservicebadges = array_merge($newprojectservicebadges,$newpsb);
            }
            $project['serviceBadges'] = $newprojectservicebadges;

            $projectfeatures = json_decode($project['features'],true);
            $project['features'] = $projectfeatures;

            $projectprogramminglanguages = json_decode($project['programmingLanguages'],true);
            $project['programmingLanguages'] = $projectprogramminglanguages;
            
            $new = ["id-" . $project["id"] => array_merge($project,$images['id-' . $project["id"]],$images["gallery"] ?? [],$images["screens"] ?? [])];
            
            $output=array_merge($output,$new);
            
        }

        echo json_encode($output);
        
    } else if( array_key_exists("cat", $_GET) && !empty($_GET['cat']) && array_key_exists("count", $_GET) && !empty($_GET['count']) ) {
        //$get all project data from db
        //$get all project image from storage

        $cat = htmlspecialchars($_GET['cat']);
        $count = htmlspecialchars($_GET['count']);
        $reset = array_key_exists("reset", $_GET) && !empty($_GET['reset']) ? true : false;

        
        // set in session

        //first req / reset
        if(!array_key_exists("projectsNav",$_SESSION) || $reset){ 
            $_SESSION["projectsNav"]["cat"] = null;
            $_SESSION["projectsNav"]["offset"] = null;
            $_SESSION["projectsNav"]["count"] = null;
        }
        //change cat
        if($_SESSION["projectsNav"]["cat"] != $cat ){
            $_SESSION["projectsNav"]["cat"] = $cat;
            $_SESSION["projectsNav"]["count"] = $count;
            $_SESSION["projectsNav"]["offset"] = 0;
        }else{//get next (in same cat)
            $diff = abs($_SESSION["projectsNav"]["count"] - $count);
            if($_SESSION["projectsNav"]["count"] < $count ){
                $_SESSION["projectsNav"]["offset"] = ($_SESSION["projectsNav"]["offset"] + $count) - ($diff);
            }else{
                $_SESSION["projectsNav"]["offset"] = ($_SESSION["projectsNav"]["offset"] + $count) + ($diff);
            }
            $_SESSION["projectsNav"]["count"] = $count;
        }

        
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