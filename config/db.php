<?php
// Description: This file establishes the database connection (PostgreSQL).

$host = "localhost";
$db_name = "travel_agency";
$username = "postgres"; // Or your specific PostgreSQL user
$password = "11223344"; // The password you provided

try {
    // We are using PDO to connect to PostgreSQL
    $dsn = "pgsql:host=$host;dbname=$db_name";
    $conn = new PDO($dsn, $username, $password);

    // Setting the error mode to detect if an error occurs
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    // If successful, the connection works.
    // echo "Connected to Database successfully"; 
} catch (PDOException $e) {
    // If an error occurs, it is caught and displayed here
    echo "Connection failed: " . $e->getMessage();
}
?>