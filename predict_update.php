<?php

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "ml";


$conn = new mysqli($servername, $username, $password, $dbname);


if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}


if (isset($_GET['id']) && isset($_GET['predict'])) {
    $studentId = $_GET['id'];
    $predictedGrade = $_GET['predict'];

    
    $sql = "UPDATE student SET predicted = ? WHERE student_id = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("di", $predictedGrade, $studentId);
    $stmt->execute();

    
    $stmt->close();
    $conn->close();

    
    echo "Predicted grade updated successfully!";
} else {
    echo "Required parameters missing for updating predicted grade.";
}
?>
