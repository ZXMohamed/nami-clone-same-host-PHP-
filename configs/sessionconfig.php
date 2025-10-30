<?php
    ini_set("session.cookie_samesite","None");
    ini_set("session.cookie_secure",'1');
    ini_set("session.cookie_httponly",'1');

    session_start();
?>