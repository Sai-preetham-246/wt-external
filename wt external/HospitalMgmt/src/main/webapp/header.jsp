<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>VNRVJIET - Hospital Management</title>
    <!-- Modern Font: Inter -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <!-- Header Section -->
    <header class="header">
        <div class="container header-content">
            <div class="logo-container">
                <a href="${pageContext.request.contextPath}/doctors">
                    <img src="https://www.vnrvjiet.ac.in/assets/vnrvjiet-full-logo-C1XVE-Db.png" alt="VNRVJIET Logo" class="logo" onerror="this.src='https://via.placeholder.com/150x50?text=VNRVJIET'">
                </a>
                <div class="header-titles">
                    <h1>VNR VIGNANA JYOTHI INSTITUTE OF ENGINEERING AND TECHNOLOGY</h1>
                    <h2>Hospital Management System</h2>
                </div>
            </div>
        </div>
    </header>

    <main class="container main-content" style="display: block;">
