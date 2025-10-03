<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "ml";


$conn = new mysqli($servername, $username, $password, $dbname);


if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}


$sqlTotalRows = "SELECT COUNT(*) AS total_rows FROM student";
$resultTotalRows = $conn->query($sqlTotalRows);
$totalRows = $resultTotalRows->fetch_assoc()['total_rows'];


$sqlHighestPredicted = "SELECT MAX(predicted) AS highest_predicted FROM student";
$resultHighestPredicted = $conn->query($sqlHighestPredicted);
$highestPredicted = $resultHighestPredicted->fetch_assoc()['highest_predicted'];


$sqlAveragePredicted = "SELECT AVG(predicted) AS average_predicted FROM student";
$resultAveragePredicted = $conn->query($sqlAveragePredicted);
$averagePredicted = $resultAveragePredicted->fetch_assoc()['average_predicted'];


$sqlLowestPredicted = "SELECT MIN(predicted) AS lowest_predicted FROM student";
$resultLowestPredicted = $conn->query($sqlLowestPredicted);
$lowestPredicted = $resultLowestPredicted->fetch_assoc()['lowest_predicted'];


$response = array(
    'total_rows' => $totalRows,
    'highest_predicted' => $highestPredicted,
    'average_predicted' => $averagePredicted,
    'lowest_predicted' => $lowestPredicted
);


echo json_encode($response);

$conn->close();
?>
