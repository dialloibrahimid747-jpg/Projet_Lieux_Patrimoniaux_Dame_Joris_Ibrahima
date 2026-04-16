-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost:8889
-- Généré le : dim. 12 avr. 2026 à 09:43
-- Version du serveur : 8.0.44
-- Version de PHP : 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `culture`
--

-- --------------------------------------------------------

--
-- Structure de la table `lieux_patrimoniaux`
--

CREATE TABLE `lieux_patrimoniaux` (
  `id` int DEFAULT NULL,
  `nom` varchar(21) DEFAULT NULL,
  `description` varchar(269) DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `reference_wikidata` varchar(37) DEFAULT NULL,
  `coordonnees` varchar(27) DEFAULT NULL,
  `ville` varchar(17) DEFAULT NULL,
  `pays` varchar(6) DEFAULT NULL,
  `date_construction` varchar(12) DEFAULT NULL,
  `type_lieu` varchar(13) DEFAULT NULL,
  `url_reference` varchar(36) DEFAULT NULL,
  `latitude` decimal(8,6) DEFAULT NULL,
  `longitude` decimal(8,6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Déchargement des données de la table `lieux_patrimoniaux`
--

INSERT INTO `lieux_patrimoniaux` (`id`, `nom`, `description`, `image`, `reference_wikidata`, `coordonnees`, `ville`, `pays`, `date_construction`, `type_lieu`, `url_reference`, `latitude`, `longitude`) VALUES
(1, 'Tour Eiffel', 'tour située sur le Champ de Mars à Paris, France', 'https://upload.wikimedia.org/wikipedia/commons/a/a8/Tour_Eiffel_Wikimedia_Commons.jpg', 'https://www.wikidata.org/wiki/Q243', '48°51\'30\"N, 2°17\'40\"E', 'Paris', 'France', '1889', 'Monument', 'https://www.toureiffel.paris/fr', 48.858400, 2.294500),
(2, 'Notre-Dame de Paris', 'Cathédrale gothique majeure située sur l’île de la Cité.', 'https://upload.wikimedia.org/wikipedia/commons/a/af/Notre-Dame_de_Paris_2013-07-24.jpg', 'https://www.wikidata.org/wiki/Q2981', '48°51\'11\"N, 2°20\'59\"E', 'Paris', 'France', '1345', 'Religieux', 'https://www.notredamedeparis.fr', 48.853056, 2.349722),
(3, 'Musée du Louvre', 'Il est créé un établissement public national à caractère administratif, placé sous la tutelle du ministre chargé de la culture, regroupant le musée national du Louvre et le musée national Eugène Delacroix, dénommé « Établissement public du musée du Louvre ». (Français)', 'https://upload.wikimedia.org/wikipedia/commons/a/a2/Louvre_Courtyard%2C_Looking_West.jpg', 'https://www.wikidata.org/wiki/Q19675', '48°51\'40\"N, 2°20\'9\"E', 'Paris', 'France', '1793', 'Musée', 'https://www.louvre.fr', 48.861111, 2.335833),
(4, 'Château de Versailles', 'Résidence royale célèbre pour son architecture et ses jardins.', 'https://download.vikidia.org/fr/images/9/9b/Chateau-de-versailles-cour-1.jpg', 'https://www.wikidata.org/wiki/Q2946', '48°48\'17\"N, 2°7\'13\"E', 'Versailles', 'France', '1682', 'Palais', 'https://www.chateauversailles.fr', 48.804722, 2.120278),
(5, 'Mont-Saint-Michel', 'Site insulaire avec abbaye médiévale classée au patrimoine mondial.', 'https://upload.wikimedia.org/wikipedia/commons/d/d1/Mont_St_Michel_3%2C_Brittany%2C_France_-_July_2011.jpg', 'https://www.wikidata.org/wiki/Q20892', '48°38\'9\"N, 1°30\'37\"O', 'Mont-Saint-Michel', 'France', '966', 'Patrimoine', 'https://www.ot-montsaintmichel.com', 48.635833, -1.510278),
(6, 'Panthéon', 'Monument accueillant les grandes figures françaises.', 'https://upload.wikimedia.org/wikipedia/commons/5/58/Panthéon%2C_Paris_25_March_2012.jpg', 'https://www.wikidata.org/wiki/Q188856', '48°50\'46.31\"N, 2°20\'45.98\"E', 'Paris', 'France', '1790', 'Monument', 'https://www.paris-pantheon.fr', 48.846197, 2.346106),
(7, 'Arc de Triomphe', 'Monument commémoratif dédié aux armées françaises.', 'https://upload.wikimedia.org/wikipedia/commons/7/79/Arc_de_Triomphe%2C_Paris_21_October_2010.jpg', 'https://www.wikidata.org/wiki/Q64436', '48°52\'25.6\"N, 2°17\'42.1\"E', 'Paris', 'France', '1836', 'Monument', 'https://www.paris-arc-de-triomphe.fr', 48.873778, 2.295028),
(8, 'Pont du Gard', 'Aqueduc romain antique classé au patrimoine mondial.', 'https://upload.wikimedia.org/wikipedia/commons/4/42/Pont_du_Gard_BLS.jpg', 'https://www.wikidata.org/wiki/Q189764', '43°56\'50\"N, 4°32\'8\"E', 'Vers-Pont-du-Gard', 'France', 'Ier siècle', 'Antique', 'https://www.pontdugard.fr', 43.947222, 4.535556),
(9, 'Abbaye de Cluny', 'Ancienne abbaye bénédictine majeure du Moyen Âge.', 'https://upload.wikimedia.org/wikipedia/commons/2/21/Cluny-Abtei-Ostfluegel-mtob.jpg', 'https://www.wikidata.org/wiki/Q220301', '46°26\'5.43\"N, 4°39\'34.10\"E', 'Cluny', 'France', '910', 'Abbaye', 'https://www.cluny-tourisme.com', 46.434842, 4.659472),
(10, 'Cité de Carcassonne', 'Ville fortifiée médiévale remarquable.', 'https://upload.wikimedia.org/wikipedia/commons/7/7b/Cit%C3%A9_de_Carcassonne.jpg', 'https://www.wikidata.org/wiki/Q389269', '43°12\'23.18\"N, 2°21\'49.64\"E', 'Carcassonne', 'France', 'XIIIe siècle', 'Fortification', 'https://www.remparts-carcassonne.fr', 43.206439, 2.363789),
(11, 'Sainte-Chapelle', 'Chapelle gothique célèbre pour ses vitraux.', 'https://upload.wikimedia.org/wikipedia/commons/3/33/Szensapel.jpg', 'https://www.wikidata.org/wiki/Q193193', '48°51\'19.33\"N, 2°20\'42.10\"E', 'Paris', 'France', '1248', 'Religieux', 'https://www.sainte-chapelle.fr', 48.855369, 2.345028),
(12, 'Opéra Garnier', 'Opéra parisien du XIXe siècle à l’architecture monumentale.', 'https://upload.wikimedia.org/wikipedia/commons/d/dc/Paris_Opera_full_frontal_architecture%2C_May_2009.jpg', 'https://www.wikidata.org/wiki/Q187840', '48°52\'19\"N, 2°19\'54\"E', 'Paris', 'France', '1875', 'Opéra', 'https://www.operadeparis.fr', 48.871944, 2.331667);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
