<?php

// $basedir = dirname(__FILE__) . DIRECTORY_SEPARATOR;
include("configrution.php");

session_start([
     'cookie_lifetime' => 86400,
    'read_and_close'  => false
]);

//*services db 
//$all load services
// echo "<br>".json_encode(getservices("5"));
function getservices($id) {

    global $conn;

    //$get language form session
    $language = array_key_exists("lang",$_SESSION) ? strtolower($_SESSION["lang"]) : "en";
// echo $_SESSION["lang"];
    $asm = [];
    
    $services=[];
    $objectives=[];

    // $servicessql = ($id=="all")?"SELECT * FROM services":"SELECT * FROM services where id = ".$id;
    $objectivesgroup = "CONCAT('[', GROUP_CONCAT('\"', objectives.`objective-".$language."`, '\"'), ']')";
    $servicessql = "SELECT services.id,services.`title-".$language."` as title ,services.`description-".$language."` as description ,".$objectivesgroup." as objectives FROM services JOIN objectives ON objectives.id = services.id ".(($id=="all")? "" : "where services.id = ".$id)." GROUP BY services.id";
    $servicesresult = $conn->query($servicessql);

    if ($servicesresult->num_rows > 0) {

        $services = $servicesresult->fetch_all(MYSQLI_ASSOC);

    } else {

        //$send []

    }

    // $objectivessql = ($id=="all")?"SELECT * FROM objectives":"SELECT * FROM objectives  where id = ".$id;
    // $objectivesresult = $conn->query($objectivessql);

    // if ($objectivesresult->num_rows > 0) {

    //     $objectives = $objectivesresult->fetch_all(MYSQLI_ASSOC);

    // } else {

    //     //$send {}

    // }

    //$assemble data
    $asm = array_merge($services);//$objectives



    return $asm;

}

//*services why-sec + QA
//$all load services
// echo "<br>".json_encode(getwhysec());
function getwhysec() {
    global $conn;
    
    $asm = [];
    
    $whysec=[];

    $whysecsql = "SELECT * FROM `why-sec`";
    $whysecresult = $conn->query($whysecsql);

    if ($whysecresult->num_rows > 0) {

        $whysec = $whysecresult->fetch_all(MYSQLI_ASSOC);

    } else {

        //$send []

    }

    $asm = $whysec;



    return $asm;
}
// echo "<br>".json_encode(getQA());
function getQA() {
    global $conn;
    
    $asm = [];
    
    $QA=[];

    $QAsql = "SELECT * FROM `q&a`";
    $QAresult = $conn->query($QAsql);

    if ($QAresult->num_rows > 0) {

        $QA = $QAresult->fetch_all(MYSQLI_ASSOC);

    } else {

        //$send []

    }

    $asm = $QA;



    return $asm;
}

//*products db
//$all products join services badges
// echo "<br>".json_encode(getproducts("all"));
function getproducts($id) {

    global $conn;

    //$get language form session
    $language = array_key_exists("lang",$_SESSION) ? strtolower($_SESSION["lang"]) : "en";
    // echo $language;
    $asm = [];
    
    $products=[];
    $servicebadge=[];
    $objectives=[];
    $features=[];
    $programminglanguages=[];

    // $productssql = ($id=="all")?"SELECT * FROM products":"SELECT * FROM products where id = ".$id;
    
    $servicebadgesgroup = "CONCAT( '[', GROUP_CONCAT( '{', '\"id\":\"', `service-badge`.id, '\",', '\"title\":\"', `service-badge`.`title-".$language."`, '\",', '\"link\":\"', `products_service_badge`.link, '\"', '}' ), ']' )";
    $productssql = "SELECT products.id, products.`title-".$language."` as title, products.`description-".$language."` as description, ".$servicebadgesgroup." AS serviceBadges FROM products_service_badge JOIN products ON products.id = products_service_badge.pid JOIN `service-badge` ON `service-badge`.id = products_service_badge.sbid GROUP BY products.id";
    
    $productsresult = $conn->query($productssql);

    if ($productsresult->num_rows > 0) {

        $products = $productsresult->fetch_all(MYSQLI_ASSOC);

    } else {

        //$send []

    }

    // $servicebadgesql = ($id=="all")?"SELECT * FROM products_service_badge":"SELECT * FROM products_service_badge where pid = ".$id;
    // $servicebadgeresult = $conn->query($servicebadgesql);

    // if ($servicebadgeresult->num_rows > 0) {

    //     $servicebadge = $servicebadgeresult->fetch_all(MYSQLI_ASSOC);

    // } else {

    //     //$send []

    // }

    //$if $id != all => get 
    if($id != "all"){
        $servicebadgesgroup = "CONCAT('[', GROUP_CONCAT('{ \"id\" : \"', `service-badge`.id, '\",' , '\"title\" : \"', `service-badge`.title, '\" }'), ']')";
        $objectivesgroup = "CONCAT('[', GROUP_CONCAT('\"', products_objectives.objective, '\"'), ']')";
        $objectivessql = "SELECT products.id,products.title,products.description,".$servicebadgesgroup."as servicebadges,".$objectivesgroup." as objectives FROM products_service_badge psb JOIN products ON products.id = psb.pid JOIN `service-badge` ON `service-badge`.id = psb.sbid JOIN products_objectives ON products_objectives.id = products.pid where products.id = ".$id." GROUP BY products.id;";
        $objectivesresult = $conn->query($objectivessql);

        if ($objectivesresult->num_rows > 0) {

            $objectives = $objectivesresult->fetch_all(MYSQLI_ASSOC);

        } else {

            //$send {}

        }

        $featuressql = "SELECT * FROM products_features  where id = ".$id;
        $featuresresult = $conn->query($featuressql);

        if ($featuresresult->num_rows > 0) {

            $features = $featuresresult->fetch_all(MYSQLI_ASSOC);

        } else {

            //$send {}

        }

        $programminglanguagessql = "SELECT * FROM products_programming_languages  where pid = ".$id;
        $programminglanguagesresult = $conn->query($programminglanguagessql);

        if ($programminglanguagesresult->num_rows > 0) {

            $programminglanguages = $programminglanguagesresult->fetch_all(MYSQLI_ASSOC);

        } else {

            //$send {}

        }

    }

    //$assemble data
    $asm = array_merge($products,$objectives,$features,$programminglanguages);//$servicebadge



    return $asm;

}

//*statistics db
//$all statistics
// echo "<br>".json_encode(getstatistics());
function getstatistics() {
    global $conn;
    
    //$get language form session
    $language = array_key_exists("lang",$_SESSION) ? strtolower($_SESSION["lang"]) : "en";

    $asm = [];
    
    $statistics=[];

    $statisticssql = "SELECT id,`title-".$language."` as title , value , type FROM `statistics`";
    $statisticsresult = $conn->query($statisticssql);

    if ($statisticsresult->num_rows > 0) {

        $statistics = $statisticsresult->fetch_all(MYSQLI_ASSOC);

    } else {

        //$send []

    }

    $asm = $statistics;



    return $asm;
}

//*projects db
//$from portfolio-category
// echo "<br>".json_encode(getportfolioscategory("all"));
function getportfolioscategory() {

    global $conn;

    //$get language form session
    $language = array_key_exists("lang",$_SESSION) ? strtolower($_SESSION["lang"]) : "en";
    // echo $language;
    $asm = [];
    
    $category=[];

    $categorysql = "SELECT `portfolio-category`.id, `portfolio-category`.`title-".$language."` as title FROM `portfolio-category`";
    
    $categoryresult = $conn->query($categorysql);

    if ($categoryresult->num_rows > 0) {

        $category = $categoryresult->fetch_all(MYSQLI_ASSOC);

    } else {

        //$send []

    }

    //$assemble data
    $asm = array_merge($category);


    return $asm;

}
//$from projects
// echo "<br>".json_encode(getprojectbyid("all"));
function getprojectbyid($id) {

    global $conn;

    //$get language form session
    $language = array_key_exists("lang",$_SESSION) ? strtolower($_SESSION["lang"]) : "en";
    // echo $language;
    $asm = [];
    
    $projects=[];
    $servicebadge=[];
    $objectives=[];
    $features=[];
    $programminglanguages=[];

    // $projectssql = ($id=="all")?"SELECT * FROM projects":"SELECT * FROM projects where id = ".$id;
    
    //$servicebadgesgroup = "CONCAT( '[', GROUP_CONCAT( '{', '\"id\":\"', `service-badge`.id, '\",', '\"title\":\"', `service-badge`.`title-".$language."`, '\",', '\"link\":\"', `projects_service_badge`.link, '\"', '}' ), ']' )";
    
    $projectssql = "SELECT projects.id, projects.`title-".$language."` as title, projects.`description-".$language."` as description, ".$servicebadgesgroup." AS serviceBadges FROM projects_service_badge JOIN projects ON projects.id = projects_service_badge.pid JOIN `service-badge` ON `service-badge`.id = projects_service_badge.sbid GROUP BY projects.id";
    
    $projectsresult = $conn->query($projectssql);

    if ($projectsresult->num_rows > 0) {

        $projects = $projectsresult->fetch_all(MYSQLI_ASSOC);

    } else {

        //$send []

    }

    // $servicebadgesql = ($id=="all")?"SELECT * FROM projects_service_badge":"SELECT * FROM projects_service_badge where pid = ".$id;
    // $servicebadgeresult = $conn->query($servicebadgesql);

    // if ($servicebadgeresult->num_rows > 0) {

    //     $servicebadge = $servicebadgeresult->fetch_all(MYSQLI_ASSOC);

    // } else {

    //     //$send []

    // }

    //$if $id != all => get 
    if($id != "all"){
        $servicebadgesgroup = "CONCAT('[', GROUP_CONCAT('{ \"id\" : \"', `service-badge`.id, '\",' , '\"title\" : \"', `service-badge`.title, '\" }'), ']')";
        $objectivesgroup = "CONCAT('[', GROUP_CONCAT('\"', projects_objectives.objective, '\"'), ']')";
        $objectivessql = "SELECT projects.id,projects.title,projects.description,".$servicebadgesgroup."as servicebadges,".$objectivesgroup." as objectives FROM projects_service_badge psb JOIN projects ON projects.id = psb.pid JOIN `service-badge` ON `service-badge`.id = psb.sbid JOIN projects_objectives ON projects_objectives.id = projects.pid where projects.id = ".$id." GROUP BY projects.id;";
        $objectivesresult = $conn->query($objectivessql);

        if ($objectivesresult->num_rows > 0) {

            $objectives = $objectivesresult->fetch_all(MYSQLI_ASSOC);

        } else {

            //$send {}

        }

        $featuressql = "SELECT * FROM projects_features  where id = ".$id;
        $featuresresult = $conn->query($featuressql);

        if ($featuresresult->num_rows > 0) {

            $features = $featuresresult->fetch_all(MYSQLI_ASSOC);

        } else {

            //$send {}

        }

        $programminglanguagessql = "SELECT * FROM projects_programming_languages  where pid = ".$id;
        $programminglanguagesresult = $conn->query($programminglanguagessql);

        if ($programminglanguagesresult->num_rows > 0) {

            $programminglanguages = $programminglanguagesresult->fetch_all(MYSQLI_ASSOC);

        } else {

            //$send {}

        }

    }

    //$assemble data
    $asm = array_merge($projects,$objectives,$features,$programminglanguages);//$servicebadge



    return $asm;

}
//$6 from projects
// echo "<br>".json_encode(getprojectsbycat("all"));
function getprojectsbycat($cat,$count) {

    global $conn;

    //$get language form session
    $language = array_key_exists("lang",$_SESSION) ? strtolower($_SESSION["lang"]) : "en";
    // echo $language;
    $asm = [];
    
    $projects=[];

    if($cat == "all"){
    
        $projectssql = "SELECT projects.id, projects.`title-".$language."` as title, projects.`description-".$language."` as description FROM projects ORDER BY projects.id DESC LIMIT ".$count;

        $projectsresult = $conn->query($projectssql);

        if ($projectsresult->num_rows > 0) {

            $projects = $projectsresult->fetch_all(MYSQLI_ASSOC);

        } else {

            //$send []

        }
    }//else(){}


    //$assemble data
    $asm = array_merge($projects,[]);

    return $asm; //+has more

}

//*jobs db
//$all jobs
// echo "<br>".json_encode(getjobs());
function getjobs() {
    global $conn;
    
    $asm = [];
    
    $jobs=[];

    $jobssql = "SELECT * FROM `open-jobs`";
    $jobsresult = $conn->query($jobssql);

    if ($jobsresult->num_rows > 0) {

        $jobs = $jobsresult->fetch_all(MYSQLI_ASSOC);

    } else {

        //$send []

    }

    $asm = $jobs;



    return $asm;
}





        // while($row = $servicesresult->fetch_assoc()) {
        //     echo "id: " . $row["id"]. " - Name: " . $row["firstname"]. " " . $row["lastname"]. "<br>";
        // }