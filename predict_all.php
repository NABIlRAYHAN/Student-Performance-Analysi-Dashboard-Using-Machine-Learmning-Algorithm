<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "ml";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql = "SELECT * FROM student";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $studentId = $row['student_id'];
        $quiz1 = $row['quiz_1'];
        $midterm1 = $row['midterm_1'];
        $midterm2 = $row['midterm_2'];
        $assignment1 = $row['assignment_1'];
        $assignment2 = $row['assignment_2'];
        $assignment3 = $row['assignment_3'];
        $pro10 = $row['pro_10'];
        $ad10 = $row['ad_10'];

        
        $url = 'http://127.0.0.1:5000/api/predict_grades';
        $queryParams = http_build_query(array(
            'quiz1' => $quiz1,
            'midterm1' => $midterm1,
            'midterm2' => $midterm2,
            'assignment1' => $assignment1,
            'assignment2' => $assignment2,
            'assignment3' => $assignment3,
            'pro10' => $pro10,
            'ad10' => $ad10
        ));

        $finalUrl = $url . '?' . $queryParams;

       
        $result_api = file_get_contents($finalUrl);

        if ($result_api !== false) {
            $predictedGrade = json_decode($result_api)->predicted_grade;

           
            $updateSql = "UPDATE student SET predicted = $predictedGrade WHERE student_id = $studentId";
            if ($conn->query($updateSql) === TRUE) {
                echo "Predicted grade updated for student ID: " . $studentId . "<br>";
            } else {
                echo "Error updating record: " . $conn->error . "<br>";
            }
        } else {
            echo "Failed to fetch predicted grade for student ID: " . $studentId . "<br>";
        }
    }
} else {
    echo "No rows found in the 'student' table";
}

$conn->close();
?>
