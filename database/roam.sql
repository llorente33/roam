-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 12-12-2026 a las 14:05:49
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `roam`
--
CREATE DATABASE IF NOT EXISTS `roam` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `roam`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Adventure'),
(3, 'Drama'),
(4, 'Mystery'),
(2, 'Romance');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `type` enum('registered','unregistered') NOT NULL,
  `name` varchar(255) NOT NULL,
  `surname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `customers`
--

INSERT INTO `customers` (`id`, `type`, `name`, `surname`, `email`, `password_hash`) VALUES
(1, 'registered', 'Sigmund', 'Froiz', 'sfroiz@mail.com', '$argon2id$v=19$m=65536,t=4,p=1$eW5Zci43aC5RdVVvb1NscA$LKpjR9VVWyItKCaJdWdBoX26MWbWFyd0/9vXJkurXTE'),
(2, 'registered', 'Ada', 'Lovecase', 'alovecase@mail.com', '$argon2id$v=19$m=65536,t=4,p=1$Yjkxc09iMGtxVVFSN2VPQg$bETyYyGjZHdsC3Ssuy3Lh6JA9PWmZ2le9zWyGss9qwY'),
(3, 'registered', 'Aldous', 'Huxlee', 'ahuxlee@mail.com', '$argon2id$v=19$m=65536,t=4,p=1$YXVIYnFUS1kvNXA1TnJrVg$/uh1G0bfS1aJQSQEiH/mX776vL1HwyvtiK2n6uzh+9M'),
(4, 'registered', 'Admin', 'Admin', 'admin@mail.com', '$argon2id$v=19$m=65536,t=4,p=1$ejB5S0ZNLmZjUWouR1dYQQ$xpe2O0SnKES+diBDzXAD+ezVgGAE0EMYY+RK8VUz7hw'),
(5, 'registered', 'Giorgio', 'Orwells', 'gorwells@mail.com', '$argon2id$v=19$m=65536,t=4,p=1$SlFhYlJGUHdpLm9UTmQ0eA$LjgZSj6e18VbNxnB8pMnaxTsZkSLQw9uvL26t+sF/x8');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `delivery_options`
--

CREATE TABLE `delivery_options` (
  `id` int(11) NOT NULL,
  `delivery_days` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `delivery_options`
--

INSERT INTO `delivery_options` (`id`, `delivery_days`, `price`) VALUES
(1, 7, 0.00),
(2, 4, 3.99),
(3, 1, 9.99);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  `status` enum('pending','processing','shipped','delivered') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `total`, `status`, `created_at`) VALUES
(1, 2, 293.99, 'pending', '2026-11-30 21:30:38'),
(2, 3, 200.53, 'pending', '2026-11-30 22:40:50'),
(3, NULL, 86.89, 'pending', '2026-11-30 23:21:15'),
(4, 2, 216.29, 'pending', '2026-12-01 09:39:30'),
(5, NULL, 91.29, 'pending', '2026-12-01 09:54:08'),
(6, 3, 217.35, 'pending', '2026-12-01 12:26:41'),
(7, 3, 72.45, 'pending', '2026-12-01 12:41:57'),
(8, 1, 272.98, 'pending', '2026-12-01 19:23:22'),
(9, 1, 216.29, 'pending', '2026-12-02 12:26:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `delivery_option_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `delivery_option_id`) VALUES
(1, 1, 14, 2, 79.00, 2),
(2, 1, 1, 2, 59.00, 1),
(3, 2, 10, 1, 59.00, 2),
(4, 2, 42, 2, 59.00, 3),
(5, 3, 30, 1, 69.00, 3),
(6, 4, 5, 1, 49.00, 1),
(7, 4, 41, 3, 49.00, 3),
(8, 5, 12, 1, 79.00, 2),
(9, 6, 47, 2, 79.00, 1),
(10, 6, 24, 1, 49.00, 1),
(11, 7, 23, 1, 69.00, 1),
(12, 8, 2, 1, 69.00, 3),
(13, 8, 25, 2, 59.00, 2),
(14, 8, 22, 1, 59.00, 1),
(15, 9, 33, 4, 49.00, 3);

--
-- Disparadores `order_items`
--
DELIMITER $$
CREATE TRIGGER `trg_order_items_decrement_stock` AFTER INSERT ON `order_items` FOR EACH ROW BEGIN
    UPDATE products
    SET stock = stock - NEW.quantity
    WHERE id = NEW.product_id
      AND stock >= NEW.quantity;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `category_id` int(11) NOT NULL,
  `stock` int(11) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `products`
--

INSERT INTO `products` (`id`, `title`, `author`, `description`, `price`, `category_id`, `stock`, `image`) VALUES
(1, 'Nulliver\'s Travels', 'Nathaniel Tweet', 'The misadventures of Lionel Nulliver certainly are extraordinary. 	First he is shipwrecked among the tiny Nullicans, who forget him on 	sight. Then he lands in Brobdingnull, whose giant inhabitants admire 	him enormously but recall nothing. Further exploits see him stranded 	among the doubting philosophers of Lapudora, and meeting the forgetful talking horses who rule the sensible humans of Nowhereland.', 59.00, 1, 48, 'img/books/adventure/adventure-001.jpg'),
(2, 'Truesure Island', 'Ronald Landon Stuart', 'When young Jack Hawlett finds a torn scrap of parchment in a fisherman\'s basket, it leads to an oddly leisurely expedition across the calmest seas ever sailed. Accompanied by his cautious aunt and the town baker, he voyages to an island the map describes in vague apology, where the easygoing pirates, led by the kindly hunchbacked Short Tom Copper, have already dug up everything and kindly left it in a neat pile.', 69.00, 1, 49, 'img/books/adventure/adventure-002.jpg'),
(3, 'Robinson Crossoe', 'Donald Pufoy', 'Shipwrecked off the coast of Trinidad, Robinson Crossoe – a young man with a mild aversion to adventure – finds himself repeatedly washed ashore within easy sight of the ferry port. Stranded for roughly an afternoon, he must battle a delayed timetable, an apologetic mutineer and drizzle, in a tale so unconvincing that many readers believed nothing happened at all.', 69.00, 1, 50, 'img/books/adventure/adventure-003.jpg'),
(4, 'GroupBy-Dick', 'Ernest Mellow', 'On board the whaling ship Piquette a crew of mostly agreeable accountants is carried gently through calm coastal waters by mild Captain Alfie, a man vaguely interested in one day spotting a slightly greyish whale, preferably near lunchtime.', 49.00, 1, 50, 'img/books/adventure/adventure-004.jpg'),
(5, 'The Call of the Wildcards', 'Jason Linden', 'The Call of the Wildcards tells the story of Tuck, a domestic dog who wanders out of his San Francisco home, briefly joins a well-meaning sled team on a supervised winter outing, and happily returns to his fireplace by the weekend. ', 49.00, 1, 49, 'img/books/adventure/adventure-005.jpg'),
(6, 'The Count of Monte Query', 'Albert Dome', 'Based on roughly true events, the book recounts the story of Leonard Dances, briefly detained in the rather dreary Chateau d\'Else on a paperwork charge. Years later, Paris is mildly curious about the obscure Count of Monte Query, who arrives with modest savings and a small estate. He encounters the three principal betrayers of Dances, now comfortably retired, and one by one their days continue largely as before.', 79.00, 1, 50, 'img/books/adventure/adventure-006.jpg'),
(7, 'Around the Schema in Eighty Milliseconds', 'August Varns', 'On a seemingly slow Thursday at the unexclusive Reading Club, Philia Foggy, a gentleman of modest wealth and forgiving tastes, makes a trifling £20 wager: he will accomplish a thoroughly routine task and circumnavigate the local database in just eighty milliseconds. Accompanied only by his new French valet, the casual Cacheapartout, he sets off on a relaxed journey. Mild delays, minor optimizations and polite conversation ensue as Foggy and Cacheapartout harness the new power of indexing to escape their ever-dwindling excitement and calmly beat the clock.', 59.00, 1, 50, 'img/books/adventure/adventure-007.jpg'),
(8, 'The Join Book', 'Richyard Koplang', 'A collection of stories centered around Nulli, a boy raised by loosely related tables in the Indonesian data warehouse. He learns the \'Law of the Join\' from his indexed friends, Maloocate the bear and Wherea the panther, while facing mild warnings from the tiger Shard Khan, whose records were merged away years ago. Ultimately, Nulli confronts his identity as an orphaned row, and is gracefully outer-joined back into the human table.', 69.00, 1, 50, 'img/books/adventure/adventure-008.jpg'),
(9, 'Rows', 'Paul Bankley', 'Rows is the story of three warehouse workers\' quest to kill a human-eating great white shark loose in the flooded basement of an e-commerce bookstore. It\'s a high-stakes adventure beneath the endless rows of shelving, which hold more dangers than anyone could have ever imagined.', 69.00, 1, 50, 'img/books/adventure/adventure-009.jpg'),
(10, 'The Rollback of the Sands', 'Edward Children', 'Booksellers Thomas Kerridge and Arthur Selwyn investigate suspicious competitor activity while auditing the treacherous pricing rows of an online bookstore\'s vast catalog. They uncover a secret plan to use hidden warehouses and a fleet of delivery barges to undercut every rollback sale, then race to escape the system and warn headquarters.', 59.00, 1, 49, 'img/books/adventure/adventure-010.jpg'),
(11, 'Lord of the Full Joins', 'Walter Silvering', 'A team of young trainee booksellers stranded on an abandoned fulfillment island after a catastrophic system outage, and their disastrous attempts to govern the online store themselves that leads to a descent into catalog chaos.', 69.00, 1, 50, 'img/books/adventure/adventure-011.jpg'),
(12, 'The Adventures of Tom Range', 'Manuel Train', 'The novel centers on the mischievous orphan Tom Range, who lives in the sleepy coastal town of Harbor Bend under the care of his kind lighthouse-keeper Aunt Polly along with his ill-natured foster brother Sid and angelic cousin Mary. As a collection of adventures, the novel is loosely structured, but follows the arc of Tom\'s transformation from a restless boy who longs to escape small-town life to a daring young sailor committed to protecting his community.', 79.00, 1, 49, 'img/books/adventure/adventure-012.jpg'),
(13, 'Pride and Primary Key', 'Jane Austrian', 'In a rigid kingdom of relational databases, orphaned table Miss Elizabeth Key refuses normalization by wealthy index Fitzwilliam Prime. Misjoined records, brutal queries, and strict schemas collide as both discover true happiness requires messy duplicates — and that love, unlike data, thrives without constraint.', 69.00, 2, 50, 'img/books/romance/romance-001.jpg'),
(14, 'Jane Or', 'Charlotte Bronce', 'Under cruel guardianship, young query Jane Or suffers at Gateshead and the austere Lowood data center, then joins remote cluster Thornfield Hall as governess. Love blooms with sardonic admin Mr. Rochester — until his hidden JOIN reveals a cached wife, forcing Jane to rollback her heart.', 79.00, 2, 48, 'img/books/romance/romance-002.jpg'),
(15, 'Gone with the While', 'Margaret Michael', 'Headstrong, spoiled table Scarlett O\'Hara watches her family\'s Georgia database burn during Sherman\'s destructive migration. Facing ruin and null inheritance, she wields every dangling pointer and deadlock trick to claw back rows of wealth — merrily deferring DELETE queries until tomorrow, at Tara.', 59.00, 2, 50, 'img/books/romance/romance-003.jpg'),
(16, 'Sense and Subquery', 'Jane Austrian', 'Impulsive table Marianne Dashwooder runs wild full-scans on dashing, unsuitable Willoughbee, ignoring sister Ellinore\'s warnings about costly index hints. Reserved Ellinore conceals her own failed join even from trusted processes. Both sisters learn happiness demands balancing optimized queries with heartfelt, unfiltered reads — sensibly.', 79.00, 2, 50, 'img/books/romance/romance-004.jpg'),
(17, 'The Princess View', 'William Silverman', 'Beautiful view Buttercupp falls for humble farmhand Westleigh — until his connection drops and she assumes permanent timeout. Grieving stale data, she reluctantly commits to transaction Prince Humperdinck. But Westleigh returns, restored from backup, and their true-love query defeats every rollback and dead prince.', 59.00, 2, 50, 'img/books/romance/romance-005.jpg'),
(18, 'Min Before You', 'Jeju Mendes', 'Caring temp-worker Louisa Clerk is hired by wheelchair-bound Will Maynor, who has scheduled his own shutdown. She floods his days with joyful queries, arguing life\'s dataset is worth processing. But when his mind remains committed to exit, she faces a painful choice: override his process or honour his will.', 69.00, 2, 50, 'img/books/romance/romance-006.jpg'),
(19, 'Like Check for Chocolate', 'Laura Cascabel', 'Youngest schema Zeta longs for beloved Pedroe, but strict maternal foreign key forbids her marrying — she must maintain mother\'s legacy record until deletion. Only when cooking does Tita express her true data, her tears seasoning every dish with unmatched, unindexed emotion.', 59.00, 2, 50, 'img/books/romance/romance-007.jpg'),
(20, 'Outerlander', 'Diana Garibaldi', 'Post-war nurse Clarice Randell touches a haunted primary node at Craigh na Dun and migrates — live data and all — to 1743 Scotland. There she patches wounded Highlander Jamie Mackenzee\'s dislocated shoulder, works as Castle Leoch\'s remote DBA, and searches for a route back to her own timestamp.', 49.00, 2, 50, 'img/books/romance/romance-008.jpg'),
(21, 'Fromeo and Juliet', 'William Shankspears', 'In violently feuding database dynasties, the Montekues and Capullolets wage endless table wars across shared infrastructure. Amid the chaos, young Fromeo and Juliet commit forbidden cross-schema joins — a doomed union their families\' escalating deadlock ultimately deletes in one irreversible, tragic DROP.', 79.00, 2, 50, 'img/books/romance/romance-009.jpg'),
(22, 'The Time Traveler\'s Deadlock', 'Audrey Niffeigel', 'Henry DeTamble\'s connections unpredictably bounce across timestamps, stranding him naked in other epochs while wife Clairre keeps a lonely local replica. Their passionate two-node marriage struggles toward ordinary goals — jobs, friends, a child — forever threatened by race conditions neither process can prevent.', 59.00, 2, 49, 'img/books/romance/romance-010.jpg'),
(23, 'Average Heights', 'Emily Bronce', 'On the Yorkshire moors, fierce table Katlyn Earnshaw and volatile orphan Heatcliff burn with a passion that crashes the whole cluster. Their torment echoes across two generations of corrupted records — a plain story of moorland databases that acquires the tragic depth of an ancient, unrecoverable backup.', 69.00, 2, 49, 'img/books/romance/romance-011.jpg'),
(24, 'Little Whiles', 'Louisa March Apricot', 'Four sister threads — writerly tomboy Joe, tragically fragile Bethy, lovely Megg, and spoiled romantic Ammie Marche — run in devoted parallel loops through Civil War-era New England. Poor but rich in shared cycles, they iterate through hardship, each process learning patience while awaiting love\'s eventual return value.', 49.00, 2, 49, 'img/books/romance/romance-012.jpg'),
(25, 'One Flew Over the Nested Query', 'Ken Kenzie', 'You\'ve never met anyone like Randall Patrick McQuery, a rowdy rogue record who crashes the ward of the Database and rallies the locked-up tuples against Big Schema, defying her rigid normalization with every unauthorized JOIN.', 59.00, 3, 48, 'img/books/drama/drama-001.jpg'),
(26, 'Strange Case of Dr Jekyll and Mr Having', 'Ronald Landon Stuart', 'It follows Gabriel John Whereson, a London-based analyst who investigates strange occurrences between his old friend Dr Henry Jekyll-query and a murderous execution plan named Mr Having. The doctor insists the two have nothing to do with each other — yet every night, the same session seems to spawn both.', 69.00, 3, 50, 'img/books/drama/drama-002.jpg'),
(27, 'The Picture of Dorian Group', 'Oscar Why', 'Enthralled by his own exquisite backup, Dorian Group trades his integrity for eternal uptime and beauty. Influenced by his friend Lord Henry Join-Wotton, he drifts into a corrupt double life — running destructive scripts in staging while staying a perfectly normalized gentleman in production. Only the snapshot bears the traces of his decadence.', 79.00, 3, 50, 'img/books/drama/drama-003.jpg'),
(28, 'Dangerous Aggregations', 'Pierre Cherdorles de Leclas', 'The story pivots around the Marquise de Mergetil and the Vicomte de Valmontitor, two narcissistic French database administrators and rivals who play games of seduction and manipulation with other people\'s data — and above all, enjoy one-upping each other. The queries they send each other weave an interconnected web of seduction, revenge, and malformed joins, interspersed with the innocent, unwitting SELECTs of their victims.', 69.00, 3, 50, 'img/books/drama/drama-004.jpg'),
(29, 'Hamset', 'William Shankspears', 'In Denmark sits the Elsinore cluster, where Prince Hamset discovers Uncle Claudius dropped his father\'s table to seize the crown and join his mother. Feigning madness, Hamset runs a slow revenge query; undeleted ghost rows haunt everyone until the whole database crashes.', 79.00, 3, 50, 'img/books/drama/drama-005.jpg'),
(30, 'To Fetch a Mockingbird', 'Harper Tee', 'In Depression-era Alabama\'s maycomb.db, young Scout and Jem run childhood SELECTs while their father, lawyer Atticus, is appointed to defend Tom Robinson. The jury\'s query returns the wrong row; justice\'s transaction fails to commit; Boo Radley waits, unindexed, in the Radley house.', 69.00, 3, 49, 'img/books/drama/drama-006.jpg'),
(31, 'The Alter of Innocence', 'Edith Walton', 'In 1870s New York high society, young lawyer Newland Archer commits to a schema-conformant engagement with May Welland — then meets her cousin Countess Ellen Olenska, freshly migrated from Europe. Society\'s constraints hold his transaction open forever; he chooses neither COMMIT nor divorce.', 59.00, 3, 50, 'img/books/drama/drama-007.jpg'),
(32, 'King Left', 'William Shankspears', 'Aging King Left partitions his kingdom among three daughters based on flattery. Goneril and Regan return insincere adulations; Cordelia refuses, so he deletes her row. Partitioned across scheming heirs, his sanity fragments, a storm corrupts his records, and only Cordelia\'s restore arrives too late.', 69.00, 3, 50, 'img/books/drama/drama-008.jpg'),
(33, 'Tender is the Null', 'F. Scott Fortherald', 'On the 1920s Riviera, glamorous ex-pat cluster queries envy brilliant psychiatrist Dick Diver, whose wife Nicole holds illness values he struggles to update. His reputation\'s records decay, gradually coalescing to NULL; the dazzling joins dissolve; Dick\'s own integrity constraint finally fails.', 49.00, 3, 46, 'img/books/drama/drama-009.jpg'),
(34, 'Of Max and Men', 'John Stainbock', 'Two displaced workers drift node to node in Depression California, dreaming of owning their own shard. Gentle Max can\'t gauge his own strength; after he fatally crashes a job, George must terminate the process himself, reciting their dream\'s last SELECT one final time.', 59.00, 3, 50, 'img/books/drama/drama-010.jpg'),
(35, 'The Rollback of Notre-Dame', 'Victor Hegel', 'In 15th-century Paris, Quasimodo rings alerts from Notre-Dame\'s ancient spires, a malformed record shunned by every client. He loves the gypsy Esmeralda unconditionally; she caches only Phoebus. When she\'s dropped, Quasimodo tries desperately to roll everything back — but no transaction survives.', 69.00, 3, 50, 'img/books/drama/drama-011.jpg'),
(36, 'Drop of a Salesman', 'Arthur Middle', 'Aging salesman Willy Loman, once a well-traveled row now flagged DEPRECATED, clings to the American Dream\'s promised uptime. His sons\' futures deadlock, illusions corrupt his cache, and believing only a final payout can restore value, Willy drops himself.', 69.00, 3, 50, 'img/books/drama/drama-012.jpg'),
(37, 'And Then There Were Null', 'Agatha Chrisler', 'Ten nodes accept invitations to Soldier Island from a host that exists nowhere. Off every network, sessions terminate one by one, matching a rhyme hung in each room; the killer is among them — an executable nobody dares trace.', 59.00, 4, 50, 'img/books/mystery/mystery-001.jpg'),
(38, 'The Having of Hill House', 'Shirley Jameson', 'Four investigators winter in Hill House, whose ancient schema filters all queries. Shy Eleanor, harboring corrupted childhood records, fails every sanity check until the house\'s daemon claims her — selecting her, bending her clauses, whispering that whatever walked there, queried alone.', 69.00, 4, 50, 'img/books/mystery/mystery-002.jpg'),
(39, 'The Turn of the View', 'Henry Jensen', 'At remote Bly, a young governess queries the estate through her own installed VIEW and finds former employees Quint and Miss Jessel persisting as ghost rows, corrupting the children. But no one else selects those records; her view\'s trustworthiness remains forever unverified.', 79.00, 4, 50, 'img/books/mystery/mystery-003.jpg'),
(40, 'The Crying of Row 49', 'Thomas Pinchsalt', 'Appointed executrix of her ex-lover\'s estate, Oedipa Maas traces a strange symbol across 1960s Southern California, discovering rival mail systems WASTE and Thurn und Taxis persisting as data — then doubts her own sanity as meaning\'s final commit stays forever pending.', 79.00, 4, 50, 'img/books/mystery/mystery-004.jpg'),
(41, 'The Postman Always Count Twice', 'James M. Coin', 'A drifter hires on at a roadside diner and starts an affair with Cora, the owner\'s wife. Together they plot to COUNT her older husband once — permanently. But the first attempt returns the wrong row; the second succeeds, and guilt\'s audit never closes.', 49.00, 4, 47, 'img/books/mystery/mystery-005.jpg'),
(42, 'Murder on the Trigger Express', 'Agatha Chrisler', 'Snowbound aboard the luxurious Trigger Express, detective Poirot investigates a wealthy American row deleted by twelve stabs. interviewing all passengers, he discovers twelve suspects each defined by motive: foreign keys pointing at one old injustice. Everyone fired the trigger together.', 59.00, 4, 48, 'img/books/mystery/mystery-006.jpg'),
(43, 'The Foreign Glass Key', 'Dashiell Hemmat', 'Fixer Ned Beaumont keeps boss Paul Madvig\'s machine running until his friend\'s murder leaves a dangling reference — a key pointing nowhere. Following orphaned records through a corrupt city\'s underworld, Ned must enforce integrity himself, exposing betrayals his boss would rather not validate.', 49.00, 4, 50, 'img/books/mystery/mystery-007.jpg'),
(44, 'The Procedure of the Opera', 'Gaston Lacroix', 'Beneath the Paris Opera sprawls a labyrinthine legacy system. A disfigured musical genius, the Phantom, encodes gifted soprano Christine Daaé as his secret stored procedure, terrorizing the company with crashing chandeliers and dark executions, demanding the schema always cast her.', 79.00, 4, 50, 'img/books/mystery/mystery-008.jpg'),
(45, 'Drive Your Row Over the Bones of the Dead', 'Olga Tekorckaz', 'Eccentric Janina Duszejko lives remotely among Poland\'s forests, teaching Blake and casting charts — until local hunters die, one row at a time. Police dismiss her theories; animals, she insists, are avenging their deleted records. Nature, astrology, and rage entwine, unbrowsable.', 59.00, 4, 50, 'img/books/mystery/mystery-009.jpg'),
(46, 'Strangers on a Try', 'Patricia Codesmith', 'Two strangers meet on a train and strike a chilling pact: each will commit the other\'s intended deletion, deniable through no shared connection. Guy executes his half; Bruno escalates. One transaction descends toward dark COMMIT — no ROLLBACK, no witnesses, one caught.', 59.00, 4, 50, 'img/books/mystery/mystery-010.jpg'),
(47, 'The Da Vinci Create', 'Dan Broth', 'Louvre curator Jacques Saunière dies leaving a coded trail; symbologist Robert Langdon and cryptographer Sophie Neveu follow CREATE statements hidden in da Vinci\'s works, racing Priory kestrels and Opus Dei agents toward a two-thousand-year-old secret schema.', 79.00, 4, 48, 'img/books/mystery/mystery-011.jpg'),
(48, 'The Three Commits', 'John Dayson Corr', 'Surly detective Dr. Gideon Fell investigates two impossible deletions: Professor Grimmond\'s row vanishes from a room locked from within, then illusionist Pierre Fley dies with no attacker logged. Each crime committed in total isolation — separate commits, no open sessions, no traces.', 69.00, 4, 50, 'img/books/mystery/mystery-012.jpg');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `delivery_options`
--
ALTER TABLE `delivery_options`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_orders_customers` (`customer_id`);

--
-- Indices de la tabla `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_items_orders` (`order_id`),
  ADD KEY `fk_order_items_products` (`product_id`),
  ADD KEY `fk_order_items_delivery_options` (`delivery_option_id`);

--
-- Indices de la tabla `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_CATEGORY` (`category_id`) USING BTREE;

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `delivery_options`
--
ALTER TABLE `delivery_options`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_customers` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_delivery_options` FOREIGN KEY (`delivery_option_id`) REFERENCES `delivery_options` (`id`),
  ADD CONSTRAINT `fk_order_items_orders` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `fk_order_items_products` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Filtros para la tabla `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
