<?php
session_start();
require('../inc/fonction.php');
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Budget de la Finance</title>
    <link rel="stylesheet" href="../assets/css/style.css">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    <script src="https://unpkg.com/typed.js@2.1.0/dist/typed.umd.js"></script>
</head>
<body>
    <header class="header">
        <a href="#" class="logo">Budget de la finance</a>

        <nav class="navbar">
            <a href="#">Home</a>
            <a href="#">About</a>
            <a href="#">Ministere</a>
            <a href="#">Portfolio</a>
            <a href="#">Contact</a>
        </nav>
    </header> 
    <section class="home">
        <div class="home-content">
            <h3>Budget des citoyens</h3>
            <h1>BDC</h1>
            <h3>relatif à la <span class="text"></span></h3>
            <p>
            Le Ministère de l’Économie et des Finances présente le Budget des Citoyens 2025,
            une version simplifiée et facilement accessible de la Loi de Finances.<br>
            Ce document a été conçu pour permettre à tous les citoyens de comprendre les grandes orientations
            budgétaires de l’État.
            </p>

            <div class="home-sci">
                <a href="ministere.php?id_ministere=1"> ministere de la sante publique</a>
                <a href="ministere.php?id_ministere=2">ministere l Éducation Nationale</a>
                <a href="ministere.php?id_ministere=3">ministere des Travaux Publics</a>
                <a href="ministere.php?id_ministere=4">ministerede l Agriculture et de l Élevage</a>
                <a href="ministere.php?id_ministere=5">ministerede l Énergie et des Hydrocarbures</a>
            </div>
            <a href="#" class="btn-box">A propos</a>
        </div>
    </section> 
       
    </section>
    <script src="../main.js"></script>
</body>
</html>