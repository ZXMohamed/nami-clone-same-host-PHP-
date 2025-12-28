<?php
include ("../controls/db/controller.php");
include ("../controls/storage/controller.php");
include ("../configs/headerconfig.php");
include ("../scripts/projectsNavigator.php");


if ($_SERVER["REQUEST_METHOD"] == "GET") {

    
    if ( array_key_exists("id", $_GET) && !empty($_GET['id']) && $_GET['id']!="all" ) {
        //$get project data from db
        //$get project image from storage

        $id = htmlspecialchars($_GET['id']);

        $projects = getProjectById($id);
        if(array_key_exists("error",$projects)){
            echo json_encode($projects);
            die();
        }

        // $images = getProjectsImage($id);

        $output = [];

        foreach($projects as $project){
            
            $images = getProjectsImage($project["id"],true);

            $projectServiceBadges = json_decode($project['serviceBadges'],true);

            $newProjectServiceBadges=[];

            if($projectServiceBadges){
                foreach($projectServiceBadges as $psb){
    
                    $servicesBadgeImages = getServicesBadgeImage($psb['id']);
    
                    if(array_key_exists('id-' . $psb['id'],$servicesBadgeImages)){
                        $newPSB = [array_merge($psb,$servicesBadgeImages['id-' . $psb['id']])];
                    }
                    else{
                        $newPSB = [array_merge($psb,["image"=>null])];
                    }
    
                    $newProjectServiceBadges = array_merge($newProjectServiceBadges,$newPSB);
    
                }
            }
            
            $project['serviceBadges'] = $newProjectServiceBadges;

            $projectFeatures = json_decode($project['features'],true);
            $project['features'] = $projectFeatures;

            $projectProgrammingLanguages = json_decode($project['programmingLanguages'],true);
            $project['programmingLanguages'] = $projectProgrammingLanguages;
            
            //$new = ["id-" . $project["id"] => array_merge($project,$images['id-' . $project["id"]],$images["gallery"] ?? [],$images["screens"] ?? [])];
            if(array_key_exists('id-' . $project['id'],$images)){
                $new = array_merge($project,$images['id-' . $project["id"]],$images["gallery"] ?? [],$images["screens"] ?? []);
            }else{
                $new = array_merge($project,["image"=>null],$images["gallery"] ?? [],$images["screens"] ?? []);
            }
            
            $output=array_merge($output,$new);
            
        }

        echo json_encode($output);
        
    } else if( array_key_exists("cat", $_GET) && !empty($_GET['cat']) && array_key_exists("count", $_GET) && !empty($_GET['count']) ) {
        //$get all project data from db
        //$get all project image from storage

        $cat = htmlspecialchars($_GET['cat']);
        $count = htmlspecialchars($_GET['count']);
        $reset = array_key_exists("reset", $_GET) && !empty($_GET['reset']) ? true : false;
        $search = array_key_exists("search", $_GET) && !empty($_GET['search']) ? htmlspecialchars($_GET['search']) : null;

        navigate($cat,$count,$reset);

        /*
            // // set in session

            // //first req / reset
            // if(!array_key_exists("projectsNav",$_SESSION) || $reset){ 
            //     $_SESSION["projectsNav"]["cat"] = null;
            //     $_SESSION["projectsNav"]["offset"] = null;
            //     $_SESSION["projectsNav"]["count"] = null;
            // }
            // //change cat
            // if($_SESSION["projectsNav"]["cat"] != $cat ){
            //     $_SESSION["projectsNav"]["cat"] = $cat;
            //     $_SESSION["projectsNav"]["count"] = $count;
            //     $_SESSION["projectsNav"]["offset"] = 0;
            // }else{
            //     //get next (in same cat)
            //     $diff = abs($_SESSION["projectsNav"]["count"] - $count);
            //     if($_SESSION["projectsNav"]["count"] < $count ){
            //         $_SESSION["projectsNav"]["offset"] = ($_SESSION["projectsNav"]["offset"] + $count) - ($diff);
            //     }else{
            //         $_SESSION["projectsNav"]["offset"] = ($_SESSION["projectsNav"]["offset"] + $count) + ($diff);
            //     }
            //     $_SESSION["projectsNav"]["count"] = $count;
            // }
*/
        $projects = getProjectsByCat($cat,$count,$search);

        if(array_key_exists("error",$projects)){
            http_response_code(200);
            echo json_encode(["error"=>$projects["error"], "data"=>[]]);
            die();
        }
        
        $output = [];
        
        foreach($projects as $project){
            
            $images = getProjectsImage($project["id"]);
            
            //$new = ["id-" . $project['id'] => array_merge($project,$images['id-' . $project['id']])];
            if(array_key_exists('id-' . $project['id'],$images)){
                $new = [array_merge($project,$images['id-' . $project['id']])];
            }else{
                $new = [array_merge($project,["image"=>null])];
            }

            $output=array_merge($output,$new);
            
        }

        echo json_encode(["error"=>null, "data"=>$output]);

    }else{
        echo json_encode(["error"=>null, "data"=>[]]);
    }

}