<?php
include ("../scripts/recaptcha.php");
include ("../controls/db/controller.php");
include ("../controls/storage/controller.php");
include ("../configs/headerConfig.php");


if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // echo json_encode($_POST);
    if(array_key_exists("reCaptchaToken", $_POST) and array_key_exists("name", $_POST) and array_key_exists("email", $_POST) and array_key_exists("phone", $_POST) and array_key_exists("subject", $_POST) and array_key_exists("message", $_POST)){        
        $reCaptchaToken = htmlspecialchars($_POST["reCaptchaToken"]);
        $name = htmlspecialchars($_POST["name"]);
        $email = htmlspecialchars($_POST["email"]);
        $phone = htmlspecialchars($_POST["phone"]);
        $description = htmlspecialchars($_POST["subject"]);
        $description = htmlspecialchars($_POST["message"]);

        // validate recaptcha
        $validationBody = [
            "secret"=> $reCaptchaSecret,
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
            // contact($name,$email,$phone,$description);
        }
        
        
    }
}