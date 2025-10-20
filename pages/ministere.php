<?php
$id= $_GET['id_ministere'];
echo"<h1>Information sur le ministere : $nom </h1>"
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <?php
    $sql="SELECT * FROM ministere where Id_ministere=$id"
    $resultat= mysqli_query($connect,$sql);
        if (mysqli_num_rows($resultat) == 0){   
            echo "Ministere instrouvable";
        }
        $ministere = mysqli_feych_assoc($resultat)
        $sqldep="SELECT d.anne, d.type_depense, d.montant_depense, d.source_financement, l.anne AS loi_annee
                FROM depense d
                JOIN loi_de_finance l ON d.id_loi = l.id_loi
                WHERE d.id_ministere = $id_safe
                ORDER BY d.anne";
        
        $resultDep = mysqli_query($connect, $sqlDep);
        if (mysqli_num_rows($resultDep) > 0) {
            echo "<h2>Dépenses du ministère :</h2>";
            echo "<table border='1' cellpadding='5' cellspacing='0'>";
            echo "<tr><th>Année</th><th>Type de dépense</th><th>Montant</th><th>Source de financement</th><th>Loi de finance</th></tr>";

            while ($depense = mysqli_fetch_assoc($resultDep)) {
                echo "<tr>";
                echo "<td>" . htmlspecialchars($depense['anne']) . "</td>";
                echo "<td>" . htmlspecialchars($depense['type_depense']) . "</td>";
                echo "<td>" . number_format($depense['montant_depense'], 2, ',', ' ') . "</td>";
                echo "<td>" . htmlspecialchars($depense['source_financement']) . "</td>";
                echo "<td>" . htmlspecialchars($depense['loi_annee']) . "</td>";
                echo "</tr>";
            }

            echo "</table>";
        } 
        else {
            echo "<p>Aucune dépense trouvée pour ce ministère.</p>";
        }

    ?>
</body>
</html>