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
            <h1>Dodaj nowego pracownika</h1>
           <form action="" method="post">
            <input type="text" name='imie' placeholder='Podaj imie'>
            <input type="text" name='nazwisko' placeholder='Podaj nazwisko'>
            <input type="tel" name='phone' placeholder="+48 000 000 000">
            <input type="text" name='adres' placeholder='Podaj adres'>
            <select name="umowa" id="">
                <option value="" disabled selected>Typ umowy</option>
                <option value="Umowa o pracę">Umowa o pracę</option>
                <option value="Umowa zlecenie">Umowa zlecenie</option>
                <option value="Umowa o dzieło">Umowa o dzieło</option>
            </select>
            <button name='wyslij'>Dodaj</button>
           </form>
           <?php

            if(isset($_POST['wyslij'])){
                $imie = htmlspecialchars($_POST['imie']);
                $nazwisko = htmlspecialchars($_POST['nazwisko']);
                $telefon = htmlspecialchars($_POST['phone']);
                $adres = htmlspecialchars($_POST['adres']);
                $umowa = $_POST['umowa'];

                $connect = mysqli_connect('localhost', 'root', '', 'firma');
                $zapytanie = "INSERT INTO pracownicy VALUES(null, '$imie', '$nazwisko', '$telefon', '$adres', '$umowa')";
                mysqli_query($connect, $zapytanie);
                
            }

            ?>
        </section>
    </main>
</body>
</html>