<?php
    const AVAILABLE_LANGUAGES_FILE_PATH = "../languages/availablelanguages.json";
    function pageLangFilePath ($lang, $page) {return '../languages/'.$page.'/'.$lang.'-language.json';}
    function sharedLangFilePath ($lang) {return  '../languages/shared/'.$lang.'-language.json';}
    const SOCIAL_FILE_PATH = '../json/social.json';
    const LOCATION_FILE_PATH = '../json/location.json';
    const COMPANY_PDF_FILE_PATH= '/storage/companyfile/docs/GgRwfmRFyX1725454186.pdf';
    const SERVICES_IMAGES_PATH='/storage/services/images/';
    const WHY_SEC_IMAGES_PATH='/storage/whysec/images/';
    const PRODUCTS_IMAGES_PATH='/storage/products/images/';
    const PRODUCTS_DOCS_PATH='/storage/products/docs/';
    const PROJECTS_IMAGES_PATH='/storage/projects/images/';
    function projectsGalleryFilePath ($id) {return '/storage/projects/images/'.$id."/gallery";}
    function projectsScreensFilePath ($id) {return '/storage/projects/images/'.$id."/screens";}
    const SERVICES_BADGE_IMAGES_PATH='/storage/servicebadge/images/';
    const COUNTRY_IMAGES_PATH='/storage/country/images/';
?>