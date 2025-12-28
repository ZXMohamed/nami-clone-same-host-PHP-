<?php


// $folders = ['a', 'g', 'gl', 'u', 'w'];
// $basePath = __DIR__ . '\storage\projects\images\final\\'; // Adjust if needed
// $finalDir = $basePath . 'final\\';

$servername = "localhost";
$username = "root";
$password = "";
$database = "nami-db";

//Connect to DB
$pdo = new PDO('mysql:host=localhost;dbname='.$database.';charset=utf8', $username, $password);

// // Get title-en → id map
// $stmt = $pdo->query("SELECT id, `title-en` FROM projects");
// $titleMap = [];
// while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
//     $titleMap[$row['title-en']] = $row['id'];
// }

// foreach ($folders as $folder) {
//     $folderPath = $basePath . $folder . '\\';
//     $files = scandir($folderPath);

//     foreach ($files as $file) {echo "<br/>";
        
//         if (in_array($file, ['.', '..'])) continue;

//         $filePath = $folderPath . $file;
//         if (!is_file($filePath)) continue;

//         $filename = pathinfo($file, PATHINFO_FILENAME); // without extension
//         $ext = pathinfo($file, PATHINFO_EXTENSION);

//         if (!isset($titleMap[$filename])) {
//             echo "❌ Not found in DB: $file\n";
//             continue;
//         }

//         $id = $titleMap[$filename];
//         $newName = "$id.$ext";
//         $newFolder = $finalDir . $id . '\\';

//         if (!is_dir($newFolder)) {
//             mkdir($newFolder, 0777, true);
//         }

//         $newPath = $newFolder . $newName;

//         if (rename($filePath, $newPath)) {
//             echo "✅ Moved: $file → $newPath\n";
//         } else {
//             echo "⚠️ Failed to move: $file\n";
//         }
//     }
// }



// $basePath = __DIR__ . '\storage\projects\images\final\\'; // Adjust if needed


// $folders = array_filter(scandir($basePath), function ($item) use ($basePath) {
//     return is_dir($basePath . $item) && !in_array($item, ['.', '..']);
// });

// foreach ($folders as $folder) {
//     $id = intval($folder);
//     if ($id <= 0) {
//         echo "❌ Skipping invalid folder: $folder\n";
//         continue;
//     }

//     $folderPath = $basePath . $folder . '/';
//     $files = array_filter(scandir($folderPath), function ($file) use ($folderPath) {
//         return is_file($folderPath . $file) && !in_array($file, ['.', '..']);
//     });

//     if (empty($files)) {
//         echo "⚠️ No files in folder: $folder\n";
//         continue;
//     }

//     // Get the first image found
//     $image = array_values($files)[0];

//     // Update DB
//     $stmt = $pdo->prepare("UPDATE projects SET image = ? WHERE id = ?");
//     $success = $stmt->execute([$id, $id]);

//     if ($success) {
//         echo "✅ Updated ID $id with image $image\n";
//     } else {
//         echo "❌ Failed to update ID $id\n";
//     }
// }





// function copyFolder($source, $destination) {
//     // Check if source directory exists
//     if (!is_dir($source)) {
//         return false;
//     }

//     // Create destination directory if it doesn't exist
//     if (!is_dir($destination)) {
//         if (!mkdir($destination, 0777, true)) { // 0777 for full permissions, true for recursive creation
//             return false;
//         }
//     }

//     // Open the source directory
//     $dir = opendir($source);

//     // Loop through the contents of the source directory
//     while (($file = readdir($dir)) !== false) {
//         // Skip '.' and '..' entries
//         if ($file === '.' || $file === '..') {
//             continue;
//         }

//         $sourcePath = $source . '/' . $file;
//         $destinationPath = $destination . '/' . $file;

//         if (is_dir($sourcePath)) {
//             // If it's a directory, recursively call the function
//             if (!copyFolder($sourcePath, $destinationPath)) {
//                 closedir($dir);
//                 return false;
//             }
//         } else {
//             // If it's a file, copy it
//             if (!copy($sourcePath, $destinationPath)) {
//                 closedir($dir);
//                 return false;
//             }
//         }
//     }

//     // Close the directory handle
//     closedir($dir);

//     return true;
// }




// <?php

// // Database configuration
// $servername = "localhost";
// $username = "your_username";
// $password = "your_password";
// $dbname = "your_database_name";

// Connect to the database
// try {
//     $conn = new PDO("mysql:host=$servername;dbname=$database", $username, $password);
//     $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
// } catch(PDOException $e) {
//     die("Connection failed: " . $e->getMessage());
// }

// // SQL query to select IDs and titles
// $sql = "SELECT id, `title-en` title FROM projects";
// $stmt = $conn->prepare($sql);
// $stmt->execute();

// // Check if there are results
// if ($stmt->rowCount() > 0) {
//     // Loop through each row
//     while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
//         $id = $row['id'];
//         $title = $row['title'];

//         // Define the source and destination paths
//         // $source_folder = "./" . $title; 
//         // $destination_folder = "./" . $id; 

//         // Define the subfolders to be moved
//         $gallery_source = "./my_downloaded_images/".$title."/gallery";
//         $screens_source = "./my_downloaded_images/".$title."/screens";

//         $gallery_dest = "./storage/projects/images/".$id."/gallery";
//         $screens_dest = "./storage/projects/images/".$id."/screens";
// // echo $gallery_source . " " . $screens_source . " " .  $gallery_dest ." ". $screens_dest;
//         // Check if the source subfolders exist before moving
//         if (is_dir($gallery_source) || is_dir($screens_source)) {
//             // Move the gallery folder
//             if (copyFolder($gallery_source, $gallery_dest)) {
//                 echo "Successfully moved 'gallery' from '" . $title . "' to '" . $id . "'.<br>";
//             } else {
//                 echo "Error moving 'gallery' folder.<br>";
//             }

//             // Move the screens folder
//             if (copyFolder($screens_source, $screens_dest)) {
//                 echo "Successfully moved 'screens' from '" . $title . "' to '" . $id . "'.<br>";
//             } else {
//                 echo "Error moving 'screens' folder.<br>";
//             }
//         } else {
//             echo "Source subfolders 'gallery' or 'screens' not found for title '" . $title . "'.<br>";
//         }
//     }
// } else {
//     echo "0 results found in the database.";
// }

// // Close the connection
// $conn = null;

// ?>





<?php



// Connect to the database
// try {
//     $conn = new PDO("mysql:host=$servername;dbname=$database", $username, $password);
//     $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
//     echo "Connected successfully.<br>";
// } catch (PDOException $e) {
//     die("Connection failed: " . $e->getMessage());
// }

// // F-object containing project features
// $f_array = json_decode(file_get_contents("./o.json"),true);
// if (json_last_error() !== JSON_ERROR_NONE) {
//     die("Error decoding JSON: " . json_last_error_msg());
// }

// foreach ($f_object as $title => $data) {
    
//     // Step 1: Find the project_id from the projects table using the title
//     $sql_get_id = "SELECT id FROM projects WHERE `title-en` = :title";
//     $stmt_get_id = $conn->prepare($sql_get_id);
//     $stmt_get_id->execute([':title' => $title]);
//     $project_id = $stmt_get_id->fetchColumn();

//     if ($project_id) {
//         // Step 2: Access the English and Arabic feature arrays
//         $features_en = $data["F"];
//         $features_ar = $data["ar"]["F"];
        
//         // Step 3: Insert the features into the features table
//         $sql_insert = "INSERT INTO projects_features (id, `feature-en`, `feature-ar`) VALUES (?, ?, ?)";
//         $stmt_insert = $conn->prepare($sql_insert);

//         foreach ($features_en as $index => $feature_en) {
//             $feature_ar = isset($features_ar[$index]) ? $features_ar[$index] : null;
//             $stmt_insert->execute([$project_id, $feature_en, $feature_ar]);
//             echo "Inserted feature for project ID {$project_id} ({$title}): '{$feature_en}' and '{$feature_ar}'<br>";
//         }
//     } else {
//         echo "No project found in database for title: '{$title}'.<br>";
//     }
// }




// Prepare the INSERT statement for the projects_PL table
// $sql_insert = "INSERT INTO projects_programming_languages (pid, plid) VALUES (?, ?)";
// $stmt_insert = $conn->prepare($sql_insert);

// // Loop through each project in the decoded JSON array
// foreach ($f_array as $project_title => $project_data) {
    
//     // Step 1: Get the project ID from the projects table
//     $sql_get_pid = "SELECT id FROM projects WHERE `title-en` = ?";
//     $stmt_get_pid = $conn->prepare($sql_get_pid);
//     $stmt_get_pid->execute([$project_title]);
//     $project_id = $stmt_get_pid->fetchColumn();

//     if (!$project_id) {
//         echo "Warning: Project '{$project_title}' not found in the projects table.<br>";
//         continue; // Skip to the next project
//     }

//     // Step 2: Loop through the PL array for the current project
//     if (isset($project_data['PL']) && is_array($project_data['PL'])) {
//         foreach ($project_data['PL'] as $pl_title) {
            
//             // Step 3: Get the PL ID from the PL table
//             $sql_get_plid = "SELECT id FROM `programming-languages` WHERE title = ?";
//             $stmt_get_plid = $conn->prepare($sql_get_plid);
//             $stmt_get_plid->execute([$pl_title]);
//             $pl_id = $stmt_get_plid->fetchColumn();

//             if ($pl_id) {
//                 // Step 4: Insert both IDs into the projects_PL table
//                 try {
//                     $stmt_insert->execute([$project_id, $pl_id]);
//                     echo "Successfully inserted relationship for Project '{$project_title}' and PL '{$pl_title}'.<br>";
//                 } catch (PDOException $e) {
//                     // Handle duplicate entry errors gracefully if a project-PL pair already exists
//                     if ($e->getCode() == 23000) {
//                         echo "Relationship for Project '{$project_title}' and PL '{$pl_title}' already exists.<br>";
//                     } else {
//                         throw $e;
//                     }
//                 }
//             } else {
//                 echo "Warning: PL '{$pl_title}' not found in the PL table.<br>";
//             }
//         }
//     }
// }





// // Prepare the INSERT statement for the projects_SB table
// $sql_insert = "INSERT INTO projects_service_badge (pid, sbid, link) VALUES (?, ?, ?)";
// $stmt_insert = $conn->prepare($sql_insert);

// // Loop through each project in the decoded JSON array
// foreach ($f_array as $project_title => $project_data) {
    
//     // Step 1: Get the project ID from the projects table
//     $sql_get_pid = "SELECT id FROM projects WHERE `title-en` = ?";
//     $stmt_get_pid = $conn->prepare($sql_get_pid);
//     $stmt_get_pid->execute([$project_title]);
//     $project_id = $stmt_get_pid->fetchColumn();

//     if (!$project_id) {
//         echo "Warning: Project '{$project_title}' not found in the projects table.<br>";
//         continue; // Skip to the next project
//     }

//     // Step 2: Loop through the English and Arabic SB arrays
//     $sb_data_en = $project_data['SB'];
//     $sb_data_ar = $project_data['ar']['SB'];

//     // Loop through English SB array
//     if (is_array($sb_data_en)) {
//         foreach ($sb_data_en as $index => $sb_item) {
            
//             // Step 3: Get the SB ID from the SB table using the English title
//             $sql_get_sbid = "SELECT id FROM `service-badge` WHERE `title-en` = ?";
//             $stmt_get_sbid = $conn->prepare($sql_get_sbid);
//             $stmt_get_sbid->execute([$sb_item['title']]);
//             $sb_id = $stmt_get_sbid->fetchColumn();

//             if ($sb_id) {
//                 // Step 4: Get the link and insert into the projects_SB table
//                 $link = $sb_item['link'];
//                 try {
//                     $stmt_insert->execute([$project_id, $sb_id, $link]);
//                     echo "Successfully inserted relationship for Project '{$project_title}' and SB '{$sb_item['title']}'.<br>";
//                 } catch (PDOException $e) {
//                     if ($e->getCode() == 23000) {
//                         echo "Relationship for Project '{$project_title}' and SB '{$sb_item['title']}' already exists.<br>";
//                     } else {
//                         throw $e;
//                     }
//                 }
//             } else {
//                 echo "Warning: English SB '{$sb_item['title']}' not found in the SB table.<br>";
//             }
//         }
//     }

    // Loop through Arabic SB array and do the same
    // if (is_array($sb_data_ar)) {
    //     foreach ($sb_data_ar as $index => $sb_item) {
            
    //         $sql_get_sbid = "SELECT id FROM `service-badge` WHERE `title-ar` = ?";
    //         $stmt_get_sbid = $conn->prepare($sql_get_sbid);
    //         $stmt_get_sbid->execute([$sb_item['title']]);
    //         $sb_id = $stmt_get_sbid->fetchColumn();

    //         if ($sb_id) {
    //             $link = $sb_item['link'];
    //             try {
    //                 $stmt_insert->execute([$project_id, $sb_id, $link]);
    //                 echo "Successfully inserted relationship for Project '{$project_title}' and Arabic SB '{$sb_item['title']}'.<br>";
    //             } catch (PDOException $e) {
    //                 if ($e->getCode() == 23000) {
    //                     echo "Relationship for Project '{$project_title}' and Arabic SB '{$sb_item['title']}' already exists.<br>";
    //                 } else {
    //                     throw $e;
    //                 }
    //             }
    //         } else {
    //             echo "Warning: Arabic SB '{$sb_item['title']}' not found in the SB table.<br>";
    //         }
    //     }
    // }
// }


// // Close the connection
// $conn = null;
// ?>



<?php
// // Database connection details
// // $servername = "localhost";
// // $username = "root";
// // $password = "";
// // $dbname = "your_database_name";

// // try {
//     $conn = new PDO("mysql:host=$servername;dbname=$database", $username, $password);
//     // Set the PDO error mode to exception
//     $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

//     // Path to the directory containing category folders
//     $basePath = "../vfrvrfrfgr";

//     // Get a list of all category folders
//     $categoryFolders = scandir($basePath);

//     // Prepare a statement for inserting into projects_category
//     $stmt = $conn->prepare("INSERT INTO projects_category (pid, cid) VALUES (:pid, :cid)");

//     foreach ($categoryFolders as $categoryFolder) {
//         // Skip '.' and '..'
//         if ($categoryFolder === '.' || $categoryFolder === '..') {
//             continue;
//         }

//         // Check if it's a directory
//         $categoryPath = $basePath . '/' . $categoryFolder;
//         if (is_dir($categoryPath)) {

//             // Get the category ID from the categories table
//             $categoryTitle = $categoryFolder; // Assuming folder name is the category title
//             $cidQuery = $conn->prepare("SELECT id FROM `portfolio-category` WHERE `title-en` = ?");
//             $cidQuery->execute([$categoryTitle]);
//             $cid = $cidQuery->fetchColumn();

//             if ($cid) {
//                 // Get all files (projects) in the category folder
//                 $projectFiles = scandir($categoryPath);

//                 foreach ($projectFiles as $projectFile) {
//                     // Skip '.' and '..' and check for valid file
//                     if ($projectFile === '.' || $projectFile === '..' || !is_file($categoryPath . '/' . $projectFile)) {
//                         continue;
//                     }

//                     // Assuming the project title is the file name without the extension
//                     $projectTitle = pathinfo($projectFile, PATHINFO_FILENAME);

//                     // Get the project ID from the projects table
//                     $pidQuery = $conn->prepare("SELECT id FROM projects WHERE `title-en` = ?");
//                     $pidQuery->execute([$projectTitle]);
//                     $pid = $pidQuery->fetchColumn();

//                     if ($pid) {
//                         // Insert the project-category relationship
//                         $stmt->bindParam(':pid', $pid);
//                         $stmt->bindParam(':cid', $cid);
//                         $stmt->execute();
//                     } else {
//                         echo "Project '{$projectTitle}' not found in the 'projects' table.\n";
//                     }
//                 }
//             } else {
//                 echo "Category '{$categoryTitle}' not found in the 'categories' table.\n";
//             }
//         }
//     }

//     echo "Projects and categories have been successfully linked.\n";

// // } catch(PDOException $e) {
// //     echo "Connection failed: " . $e->getMessage();
// // }

// // Close the connection
// $conn = null;
?>

<?php 
// 1. Database Configuration
// $host = 'localhost';
// $db   = 'nami-db';
// $user = 'root';
// $pass = '';
// $charset = 'utf8mb4';

// $dsn = "mysql:host=$host;dbname=$db;charset=$charset";
// $options = [
//     PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
//     PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
//     PDO::ATTR_EMULATE_PREPARES   => false,
// ];

// try {
//     $pdo = new PDO($dsn, $user, $pass, $options);
// } catch (\PDOException $e) {
//     die("Database Connection Error: " . $e->getMessage());
// }

// 2. Helper function to create a URL-friendly slug
function slugify($text) {
    $text = strtolower($text);
    // $text = preg_replace('/[^a-z0-9\s-]/', '', $text);
    $text = preg_replace('/[\s-]+/', '-', $text);
    return trim($text, '-');
}

// 3. Fetch data from table
$stmt = $pdo->query("SELECT id, `title-ar` FROM projects");
$projects = $stmt->fetchAll();

$txt="";

// 5. Loop through projects
foreach ($projects as $project) {
    $id = $project['id'];
    $titleSlug = slugify($project['title-ar']);
    
    // Construct the URL
    $url = "/en/project-details/$titleSlug/$id";
    
    $txt = $txt.("<url>
        <loc>" . htmlspecialchars($url) . "</loc>
        <lastmod>2025-10-20</lastmod>
        <changefreq>weekly</changefreq>
        <priority>0.9</priority>
    </url>");
}
echo "<textarea>".$txt."</textArea>";
?>