<?php
    function dbResult($result){
        if($result->num_rows == null){
            http_response_code(404);
            $output = ["error" => "Data Not Found!"];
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