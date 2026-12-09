<?php
session_start();
include("../conn.php");
extract($_POST);

$exmne_id = $_SESSION['examineeSession']['exmne_id'];

// Get the current timestamp for tracking attempts
$attempt_time = date("Y-m-d H:i:s");

// Insert a new exam attempt
$insAttempt = $conn->query("INSERT INTO exam_attempt(exmne_id, exam_id, attempt_time) VALUES('$exmne_id', '$exam_id', '$attempt_time')");

if ($insAttempt) {
    $attempt_id = $conn->lastInsertId(); // Get the last inserted attempt ID

    // Insert answers for this specific attempt
    foreach ($_REQUEST['answer'] as $key => $value) {
        $answer_value = $value['correct'];
        $insAns = $conn->query("INSERT INTO exam_answers(attempt_id, axmne_id, exam_id, quest_id, exans_answer) 
                                VALUES('$attempt_id', '$exmne_id', '$exam_id', '$key', '$answer_value')");
    }

    if ($insAns) {
        $res = array("res" => "success", "msg" => "Exam submitted successfully!");
    } else {
        $res = array("res" => "failed", "msg" => "Failed to save answers!");
    }
} else {
    $res = array("res" => "failed", "msg" => "Failed to start exam attempt!");
}

echo json_encode($res);
?>
