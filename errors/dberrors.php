<?php

    include_once ("utils.php");

    function dbResult($result){

        $errorsMsgs = errorsMsgs();

        if(!$result||$result->num_rows == null){
            http_response_code(404);
            $output = ["error" => $errorsMsgs["notFound-db"]];
        }
        else if ($result->num_rows > 0) {
            http_response_code(200);
            $output = $result->fetch_all(MYSQLI_ASSOC);
        } else {
            http_response_code(200);
            $output = [];
        }

        return $output;
    }
?>