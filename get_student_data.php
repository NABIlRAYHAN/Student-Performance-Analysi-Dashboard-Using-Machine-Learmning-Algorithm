<?php

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "ml";


$conn = new mysqli($servername, $username, $password, $dbname);


if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}


if(isset($_GET['student_id'])) {
    $student_id = $_GET['student_id'];

    
    $sql = "SELECT quiz_1 , midterm_1 , assignment_1 , midterm_2, assignment_2, assignment_3, pro_10, ad_10 FROM student WHERE student_id = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $student_id);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows > 0) {
        
        $row = $result->fetch_assoc();

        
        echo json_encode($row);
    } else {
        
        echo json_encode(array('error' => 'Student not found'));
    }

    $stmt->close();
} else {
    
    echo json_encode(array('error' => 'No student ID provided'));
}

$conn->close();
?>
