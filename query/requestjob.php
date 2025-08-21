<?php
include ("../scripts/recaptcha.php");
include ("../scripts/dbcontroll.php");
include ("../scripts/storagecontroll.php");

// header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Origin: ". $_SERVER['HTTP_ORIGIN']);// echo $_SERVER['HTTP_ORIGIN'];
header('Content-Type: application/json; charset=utf-8');
header("Access-Control-Allow-Credentials: true");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");


if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // echo json_encode($_POST);
    // echo json_encode($_FILES);
    if(array_key_exists("reCaptchaToken", $_POST) and array_key_exists("name", $_POST) and array_key_exists("phone", $_POST) and array_key_exists("job", $_POST) and array_key_exists("cvFile", $_FILES)){        
        $reCaptchaToken = htmlspecialchars($_POST["reCaptchaToken"]);
        $name = htmlspecialchars($_POST["name"]);
        $email = htmlspecialchars($_POST["phone"]);
        $phone = htmlspecialchars($_POST["job"]);
        // $description = htmlspecialchars($_FILES["cvFile"]);

        // validate recaptcha
        $validationBody = [
            "secret" => $reCaptchaSecret,
            "response" => $reCaptchaToken,
            "remoteip" => $_SERVER["REMOTE_ADDR"]
        ];
        $validate = curl_init();
        curl_setopt_array($validate,[
            CURLOPT_URL=>"https://www.google.com/recaptcha/api/siteverify",
            CURLOPT_POST=>true,
            CURLOPT_RETURNTRANSFER=>true,
            CURLOPT_POSTFIELDS => $validationBody
        ]);
        $response=curl_exec($validate);
        curl_close($validate);
        $jsonResponse=json_decode($response);
        // echo $response;
        if($jsonResponse->success){
            // echo "kkkkkk";
            // setQuotationJob($name,$email,$phone,$description);
        }
        
        
    }
}