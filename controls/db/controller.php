<?php

include("../configs/dbconfig.php");
include_once("../configs/sessionconfig.php");
include_once("../errors/dberrors.php");
include_once("../configs/defaultLanguage.php");

//$get language form session
$language = array_key_exists("lang",$_SESSION) ? strtolower($_SESSION["lang"]) : $defaultLanguage;
// echo $_SESSION["lang"];


//*services
// echo "<br>".json_encode(getServices("5"));
function getServices($id) {

    global $conn, $language;

    $objectivesFormat = "CONCAT('[', GROUP_CONCAT('\"', objectives.`objective-".$language."`, '\"'), ']')";
    $requestedCols="services.id,services.`title-".$language."` as title ,services.`description-".$language."` as description ,".$objectivesFormat." as objectives";
    $tablesCollection="services JOIN objectives ON objectives.id = services.id";
    $queryCondition=($id=="all")? "" : "where services.id = ".$id;

    $servicesSQL = "SELECT ".$requestedCols." FROM ".$tablesCollection." ".$queryCondition." GROUP BY services.id";

    $servicesResult = $conn->query($servicesSQL);

    return dbResult($servicesResult);

}

//*services why-sec + QA
// echo "<br>".json_encode(getWhySec());
function getWhySec() {

    global $conn, $language;

    $whySecSQL = "SELECT id,`title-".$language."` as title ,`description-".$language."` as description  FROM `services_why-sec`";

    $whySecResult = $conn->query($whySecSQL);

    return dbResult($whySecResult);
}
// echo "<br>".json_encode(getQA());
function getQA() {

    global $conn, $language;

    $QASQL = "SELECT id,`Q-".$language."` as Q ,`A-".$language."` as A FROM `services_q&a`";

    $QAResult = $conn->query($QASQL);

    return dbResult($QAResult);
}

//*products
// echo "<br>".json_encode(getProducts("all"));
function getProducts($id) {

    global $conn, $language;

    $serviceBadgesFormat = "CONCAT( '[', GROUP_CONCAT(DISTINCT CONCAT( '{', '\"id\":\"', `service-badge`.id, '\",', '\"title\":\"', `service-badge`.`title-".$language."`, '\",', '\"link\":\"', `products_service_badge`.link, '\"', '}' )), ']' )";
    $serviceBadgeCollection="JOIN products_service_badge ON products.id = products_service_badge.pid JOIN `service-badge` ON `service-badge`.id = products_service_badge.sbid";
    
    if($id == "all"){

        $requestedCols="products.id, products.`title-".$language."` as title, products.`description-".$language."` as description, ".$serviceBadgesFormat."AS serviceBadges";
        $tablesCollection="products ".$serviceBadgeCollection;
        
        $productsSQL = "SELECT ".$requestedCols." FROM ".$tablesCollection." GROUP BY products.id";
    }
    else if($id != "all"){
        
        $programmingLanguagesFormat="CONCAT('[', GROUP_CONCAT(DISTINCT CONCAT('{','\"id\":\"', `programming-languages`.id, '\",','\"title\":\"', `programming-languages`.title, '\"','}')), ']')";
        $featuresFormat="CONCAT('[', GROUP_CONCAT(DISTINCT CONCAT('\"', products_features.`feature-".$language."`, '\"')), ']')";
        $objectivesFormat="CONCAT('[', GROUP_CONCAT(DISTINCT CONCAT('\"', products_objectives.`objective-".$language."`, '\"')), ']')";
        
        $requestedCols="products.id, products.`title-".$language."` AS title, products.`description-".$language."` AS description, ".$serviceBadgesFormat." AS serviceBadges, ".$programmingLanguagesFormat." AS programmingLanguages, ".$featuresFormat." AS features, ".$objectivesFormat." AS objectives";
        
        $programmingLanguagesCollection="LEFT JOIN products_programming_languages ON products_programming_languages.pid = products.id LEFT JOIN `programming-languages` ON `programming-languages`.id = products_programming_languages.plid";
        $featuresCollection="LEFT JOIN products_features ON products_features.id = products.id";
        $objectivesCollection="LEFT JOIN products_objectives ON products_objectives.id = products.id";
        
        $tablesCollection="products ".$serviceBadgeCollection." ".$programmingLanguagesCollection." ".$featuresCollection." ".$objectivesCollection;

        $queryCondition="where products.id = ".$id;
        
        $productsSQL = "SELECT ".$requestedCols." FROM ".$tablesCollection." ".$queryCondition." GROUP BY products.id;";
    }

    $productsResult = $conn->query($productsSQL);

    return dbResult($productsResult);

}

//*statistics
// echo "<br>".json_encode(getStatistics());
function getStatistics() {

    global $conn, $language;

    $statisticsSQL = "SELECT id,`title-".$language."` as title , value , type FROM `statistics`";
    $statisticsResult = $conn->query($statisticsSQL);

    return dbResult($statisticsResult);
}

//*projects
//$from portfolio-category
// echo "<br>".json_encode(getPortfoliosCategory("all"));
function getPortfolioCategory() {

    global $conn, $language;

    $categorySQL = "SELECT `portfolio-category`.id, `portfolio-category`.`title-".$language."` as title FROM `portfolio-category`";
    
    $categoryResult = $conn->query($categorySQL);
    
    return dbResult($categoryResult);
}
//$from projects by id
// echo "<br>".json_encode(getProjectById("6"));
function getProjectById($id) {

    global $conn, $language;

    $serviceBadgesFormat = "CONCAT( '[', GROUP_CONCAT(DISTINCT CONCAT( '{', '\"id\":\"', `service-badge`.id, '\",', '\"title\":\"', `service-badge`.`title-".$language."`, '\",', '\"link\":\"', `projects_service_badge`.link, '\"', '}' )), ']' )";
    $serviceBadgeCollection="LEFT JOIN projects_service_badge ON projects.id = projects_service_badge.pid LEFT JOIN `service-badge` ON `service-badge`.id = projects_service_badge.sbid";
    
    $programmingLanguagesFormat="CONCAT('[', GROUP_CONCAT(DISTINCT CONCAT('{','\"id\":\"', `programming-languages`.id, '\",','\"title\":\"', `programming-languages`.title, '\"','}')), ']')";
    $featuresFormat="CONCAT('[', GROUP_CONCAT(DISTINCT CONCAT('\"', projects_features.`feature-".$language."`, '\"')), ']')";
    // $objectivesFormat="CONCAT('[', GROUP_CONCAT(DISTINCT CONCAT('\"', projects_objectives.`objective-".$language."`, '\"')), ']')";
    
    $requestedCols="projects.id, projects.`title-".$language."` AS title, projects.`description-".$language."` AS description, ".$serviceBadgesFormat." AS serviceBadges, ".$programmingLanguagesFormat." AS programmingLanguages, ".$featuresFormat." AS features";//, .$objectivesFormat." AS objectives";
    
    $programmingLanguagesCollection="LEFT JOIN projects_programming_languages ON projects_programming_languages.pid = projects.id LEFT JOIN `programming-languages` ON `programming-languages`.id = projects_programming_languages.plid";
    $featuresCollection="LEFT JOIN projects_features ON projects_features.id = projects.id";
    // $objectivesCollection="LEFT JOIN projects_objectives ON projects_objectives.id = projects.id";
    
    $tablesCollection="projects ".$serviceBadgeCollection." ".$programmingLanguagesCollection." ".$featuresCollection;//." ".$objectivesCollection;

    $queryCondition="where projects.id = ".$id;
    
    $projectsSQL = "SELECT ".$requestedCols." FROM ".$tablesCollection." ".$queryCondition." GROUP BY projects.id;";
    
    $projectsResult = $conn->query($projectsSQL);

    return dbResult($projectsResult);

}
//from projects
// echo "<br>".json_encode(getProjectsByCat("all"));
function getProjectsByCat($cat,$count,$search) {

    global $conn, $language;
    
    //$get offset form session
    $offset = array_key_exists("offset",$_SESSION["projectsNav"]) ? $_SESSION["projectsNav"]["offset"] : 0;

    if($cat == "all"){
        $projectsSQL = "SELECT projects.id, projects.`title-".$language."` as title, projects.`description-".$language."` as description FROM projects WHERE projects.id LIKE '%".$search."%' OR projects.`title-".$language."` LIKE '%".$search."%' OR projects.`description-".$language."` LIKE '%".$search."%'  ORDER BY projects.id DESC LIMIT ".$count." OFFSET ".$offset;
    }
    else{
        $projectsSQL = "SELECT projects.id, projects.`title-".$language."` as title, projects.`description-".$language."` as description FROM projects JOIN projects_category ON projects.id = projects_category.pid WHERE projects_category.cid = ".$cat." AND (projects.id LIKE '%".$search."%' OR projects.`title-".$language."` LIKE '%".$search."%' OR projects.`description-".$language."` LIKE '%".$search."%') ORDER BY projects.id DESC LIMIT ".$count." OFFSET ".$offset;
    }

    $projectsResult = $conn->query($projectsSQL);

    return dbResult($projectsResult);

}

//*jobs
// echo "<br>".json_encode(getJobs());
function getJobs() {

    global $conn;

    $jobsSQL = "SELECT * FROM `open-jobs`";

    $jobsResult = $conn->query($jobsSQL);

    return dbResult($jobsResult);

}