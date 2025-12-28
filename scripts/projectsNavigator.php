<?php

    function navigate($cat,$count,$reset){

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
        }else{
            //get next (in same cat)
            $diff = abs($_SESSION["projectsNav"]["count"] - $count);
            if($_SESSION["projectsNav"]["count"] < $count ){
                $_SESSION["projectsNav"]["offset"] = ($_SESSION["projectsNav"]["offset"] + $count) - ($diff);
            }else{
                $_SESSION["projectsNav"]["offset"] = ($_SESSION["projectsNav"]["offset"] + $count) + ($diff);
            }
            $_SESSION["projectsNav"]["count"] = $count;
        }

    }

?>