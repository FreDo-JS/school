<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <main>
        <aside>
            <ul>
                <li><a href="index.php">Strona głowna</a></li>
                <li><a href="pracownicy.php">Pracownicy</a></li>
                <li><a href="dodajpracownika.php">Dodaj pracownika</a></li>
            </ul>
        </aside>
        <section>
            <h1>Pracownicy</h1>
            <table>
                <tr>
                    <th>id</th>
                    <th>Imie</th>
                    <th>Nazwisko</th>
                    <th>Numer telefonu</th>
                    <th>adres</th>
                    <th>Umowa</th>
                </tr>
                <?php
                $connect = mysqli_connect('localhost', 'root', '','firma');
                $zapytanie = "SELECT * FROM pracownicy";
                $wynik = mysqli_query($connect, $zapytanie);
                while($row = mysqli_fetch_array($wynik)){
                    echo "<tr>";
                    echo "<td>$row[0]</td>";
                    echo "<td>$row[1]</td>";
                    echo "<td>$row[2]</td>";
                    echo "<td>$row[3]</td>";
                    echo "<td>$row[4]</td>";
                    echo "<td>$row[5]</td>";
                    echo "</tr>";
                }
                ?>
            </table>
        </section>
    </main>
</body>
</html>