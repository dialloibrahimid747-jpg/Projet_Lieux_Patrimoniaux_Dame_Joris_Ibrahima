<?php
error_reporting(E_ALL);
ini_set("display_errors", 1);

/* Connexion */
$mysqli = new mysqli("localhost", "root", "root", "culture");

if ($mysqli->connect_error) {
    die("Erreur : " . $mysqli->connect_error);
}

/* Requête */
$sql = "SELECT * FROM lieux_patrimoniaux";
$result = $mysqli->query($sql);

$lieux = [];

if ($result) {
    while ($row = $result->fetch_assoc()) {
        $lieux[] = $row;
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Lieux patrimoniaux - Médiation culturelle</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background: #fafafa;
        }

        header {
            text-align: center;
            margin-bottom: 40px;
        }

        .lieu {
            margin-bottom: 40px;
            padding: 20px;
            border-bottom: 1px solid #ddd;
            background: white;
            border-radius: 8px;
        }

        img {
            max-width: 300px;
            width: 100%;
            height: auto;
            display: block;
            margin-bottom: 15px;
            border-radius: 8px;
        }

        a {
            color: #1a73e8;
        }

        .meta {
            color: #555;
            font-size: 0.95em;
        }
    </style>
</head>

<body>

<header>
    <h1>Lieux patrimoniaux</h1>
</header>

<main>

<?php foreach ($lieux as $lieu): ?>

<div class="lieu" itemscope itemtype="https://schema.org/TouristAttraction">

    <h2 itemprop="name">
        <?= htmlspecialchars($lieu['nom']) ?>
    </h2>

    <?php $image = $lieu['image']; ?>

    <?php if (!empty($image)): ?>

        <?php if (str_contains($image, 'wikidata.org')): ?>

            <p class="meta">
                <a href="<?= htmlspecialchars($image) ?>" target="_blank">
                    Voir la ressource sur Wikidata
                </a>
            </p>

        <?php else: ?>

            <img src="<?= htmlspecialchars($image) ?>"
                 alt="<?= htmlspecialchars($lieu['nom']) ?>"
                 itemprop="image"
                 loading="lazy">

        <?php endif; ?>

    <?php endif; ?>

    <p itemprop="description">
        <?= htmlspecialchars($lieu['description']) ?>
    </p>

    <p class="meta">
        📍 <span itemprop="addressLocality"><?= htmlspecialchars($lieu['ville']) ?></span>,
        <span itemprop="addressCountry"><?= htmlspecialchars($lieu['pays']) ?></span>
    </p>

    <p class="meta">
        🏛️ Type : <span itemprop="additionalType"><?= htmlspecialchars($lieu['type_lieu']) ?></span>
    </p>

    <p class="meta">
        📅 Construction : <span itemprop="foundingDate"><?= htmlspecialchars($lieu['date_construction']) ?></span>
    </p>

    <p class="meta">
        🌐 Coordonnées : <?= htmlspecialchars($lieu['coordonnees']) ?>
    </p>

    <div itemprop="geo" itemscope itemtype="https://schema.org/GeoCoordinates">
        <meta itemprop="latitude" content="<?= $lieu['latitude'] ?>">
        <meta itemprop="longitude" content="<?= $lieu['longitude'] ?>">
    </div>

    <p>
        🔗 <a href="<?= htmlspecialchars($lieu['url_reference']) ?>" itemprop="sameAs" target="_blank">Site officiel</a>
        |
        <a href="<?= htmlspecialchars($lieu['reference_wikidata']) ?>" target="_blank">Wikidata</a>
    </p>

</div>

<?php endforeach; ?>

</main>

</body>
</html>