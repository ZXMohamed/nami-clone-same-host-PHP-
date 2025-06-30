<?php

// $basedir = dirname(__FILE__) . DIRECTORY_SEPARATOR;
include("configrution.php");

//*services db 
//$all load services
// echo "<br>".json_encode(getservices("5"));
function getservices($id) {

    global $conn;
    
    $asm = [];
    
    $services=[];
    $objectives=[];

    // $servicessql = ($id=="all")?"SELECT * FROM services":"SELECT * FROM services where id = ".$id;
    $objectivesgroup = "CONCAT('[', GROUP_CONCAT('\"', objectives.objective, '\"'), ']')";
    $servicessql = "SELECT services.id,services.title,services.description,".$objectivesgroup." as objectives FROM services LEFT JOIN objectives ON objectives.id = services.id ".(($id=="all")? "" : "where services.id = ".$id)." GROUP BY services.id";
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
    
    $asm = [];
    
    $products=[];
    $servicebadge=[];
    $objectives=[];
    $features=[];
    $programminglanguages=[];

    // $productssql = ($id=="all")?"SELECT * FROM products":"SELECT * FROM products where id = ".$id;
    $servicebadgesgroup = "CONCAT('[', GROUP_CONCAT('{ \"id\" : \"', `service-badge`.id, '\",' , '\"title\" : \"', `service-badge`.title, '\" }'), ']')";
    $productssql = "SELECT products.id,products.title,products.description,".$servicebadgesgroup." as servicebadges FROM products_service_badge psb JOIN products ON products.id = psb.pid JOIN `service-badge` ON `service-badge`.id = psb.sbid ".(($id=="all")? "" : "where products.id = ".$id)." GROUP BY products.id;";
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
    
    $asm = [];
    
    $statistics=[];

    $statisticssql = "SELECT * FROM `statistics`";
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
//$6 from projects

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