-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 28, 2025 at 07:22 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nami-db`
--

-- --------------------------------------------------------

--
-- Table structure for table `features`
--

CREATE TABLE `features` (
  `pid` int(11) NOT NULL,
  `feature` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `links`
--

CREATE TABLE `links` (
  `pid` int(11) NOT NULL,
  `link` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `marketing-agents`
--

CREATE TABLE `marketing-agents` (
  `id` int(11) NOT NULL,
  `name` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `country` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `phone` tinytext CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `email` tinytext CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `whatsapp` tinytext CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `objectives`
--

CREATE TABLE `objectives` (
  `id` int(11) NOT NULL,
  `objective-en` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `objective-ar` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `objectives`
--

INSERT INTO `objectives` (`id`, `objective-en`, `objective-ar`) VALUES
(1, 'User interface design (UI/UX) ', 'تصميم واجهات المستخدم (UI/UX)'),
(1, 'Front and back end development ', 'تطوير الواجهات الأمامية والخلفية'),
(1, 'Search Engine Optimization (SEO) ', 'تحسين محركات البحث (SEO)'),
(1, 'E-commerce development ', 'تطوير التجارة الإلكترونية'),
(1, 'Dynamic websites ', 'المواقع الديناميكية'),
(2, 'Native apps ', 'تطبيقات أصلية (Native)'),
(2, 'Hybrid applications', 'تطبيقات هجينة (Hybrid)'),
(2, 'User interface design for applications', 'تصميم واجهة المستخدم للتطبيقات'),
(2, 'Improve application performance', 'تحسين أداء التطبيقات'),
(2, 'Integration of applications with other systems', 'تكامل التطبيقات مع الأنظمة الأخرى'),
(3, 'Social media marketing', 'التسويق عبر وسائل التواصل الاجتماعي'),
(3, 'Pay-per-click (PPC) campaigns', 'حملات الدفع لكل نقرة (PPC)'),
(3, 'Search Engine Optimization (SEO)', 'تحسين محركات البحث (SEO)'),
(3, 'Digital content creation', 'إنشاء المحتوى الرقمي'),
(3, 'Digital campaign management', 'إدارة الحملات الرقمية'),
(4, 'Business analysis', 'تحليل الأعمال'),
(4, 'Digital project planning', 'تخطيط المشاريع الرقمية'),
(4, 'Digital transformation consulting', 'استشارات التحول الرقمي'),
(4, 'Choose the appropriate technology', 'اختيار التكنولوجيا المناسبة'),
(4, 'Technical risk management', 'إدارة المخاطر التقنية'),
(5, 'Cloud hosting', 'الاستضافة السحابية'),
(5, 'Infrastructure as a Service (IaaS)', 'البنية التحتية كخدمة (IaaS)'),
(5, 'Software as a Service (SaaS)', 'البرمجيات كخدمة (SaaS)'),
(5, 'Cloud computing services', 'خدمات الحوسبة السحابية'),
(5, 'Cloud integration with other systems', 'تكامل السحابة مع الأنظمة الأخرى'),
(6, 'Graphic Design', 'تصميم الجرافيك'),
(6, 'Brand identity design', 'تصميم هوية العلامة التجارية'),
(6, 'Logos design', 'تصميم الشعارات'),
(6, 'Marketing materials design', 'تصميم المواد التسويقية'),
(6, 'User interface (UI) design', 'تصميم واجهات المستخدم (UI)');

-- --------------------------------------------------------

--
-- Table structure for table `open-jobs`
--

CREATE TABLE `open-jobs` (
  `id` int(11) NOT NULL,
  `title` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `open-jobs`
--

INSERT INTO `open-jobs` (`id`, `title`) VALUES
(1, 'PHP Developer');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio-category`
--

CREATE TABLE `portfolio-category` (
  `id` int(11) NOT NULL,
  `title-en` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `title-ar` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portfolio-category`
--

INSERT INTO `portfolio-category` (`id`, `title-en`, `title-ar`) VALUES
(1, 'Graphic Design', 'جرافيك دزاين'),
(2, 'UIUX design', 'تصميم UI/UX'),
(3, 'Applications', 'تطبيقات'),
(4, 'Websites', 'مواقع الكترونية');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `title-en` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `description-en` text CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `title-ar` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `description-ar` text CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `title-en`, `description-en`, `title-ar`, `description-ar`) VALUES
(1, 'Circle', 'A world of shopping at your fingertips. We are a unique shopping app that provides you with all your groceries and consumer goods. You can order everything your home needs, from fresh vegetables and fruits, groceries, dairy and cheese, fresh meats and poultry, frozen products of all kinds, snacks, baked goods and sweets, cleaning supplies, baby care products, personal care items, and pet food. All this and more in one place near you, just a click away. Download the app and enjoy a fast delivery experience that brings your essentials right to your doorstep, wherever you are.', 'Circle', 'عالم كامل من التسوّق على بُعد نقرة نحن تطبيق للتسوق فريد من نوعه، نوفر لك جميع المواد الغذائية والسلع الإستهلاكية، حيث نتيح لك طلب احتياجات منزلك من خضروات وفاكهة، منتجات البقالة، ألبان وجبن، لحوم ودواجن طازجة، المجمدات بأنواعها، التسالي، المخبوزات والحلويات، المنظفات، منتجات العناية بالأطفال، منتجات العناية الشخصية، أطعمة الحيوانات الأليفة، كل هذا وأكثر في مكان واحد بالقرب منك فقط على بُعد نقرة حمل التطبيق واستمتع بتجربة توصيل سريعة لاحتياجاتك تصلك أينما كُنت.'),
(2, 'Mishwar', 'We are **Mishwar**, a leading company in the delivery services sector with extensive experience in effectively meeting our customers\' needs with high quality. We are passionate about making the delivery experience easy and convenient for everyone.', 'مشوار', 'نحن مشوار، شركة رائدة في مجال خدمات التوصيل تمتلك خبرة واسعة في تلبية احتياجات عملائنا بفعالية وجودة عالية. نعمل بشغف لجعل تجربة التوصيل سهلة ومريحة بالنسبة للجميع.'),
(3, 'ADhmn', '**Odamn Home Maintenance Company** Odamn is not just an app... Odamn is a set of tools designed for you, bringing all home maintenance services right to your home, establishment, or retreat. In short, Odamn is an app, a website, a customer service center, equipment, and technicians all aimed at providing you with top-notch service. Odamn represents a new way of thinking. Our slogan is \"Home maintenance at the touch of an app on your phone.\"', 'أضمن', 'شركة اضمن للصيانة المنزلية أضمن ليست تطبيق فقط .. أضمن مجموعة ادوات صُممت لك لتكون كل خدمات الصيانة المنزلية تحت تصرفك في منزلك او منشأتك او مكان استراحتك\r\nأضمن بإختصار تطبيق وموقع الكتروني ومركز خدمة عملاء ومعدات وفنيين هدفهم تقديم خدمة تليق بكم .\r\nأضمن فكر جديد شعارنا هو ( الصيانة المنزلية على بُعد تطبيق في جوالك ) .');

-- --------------------------------------------------------

--
-- Table structure for table `products_features`
--

CREATE TABLE `products_features` (
  `id` int(11) NOT NULL,
  `feature-en` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `feature-ar` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products_features`
--

INSERT INTO `products_features` (`id`, `feature-en`, `feature-ar`) VALUES
(2, 'You can easily book your ride through the app with just a click, without any complications.', 'يمكنك بسهولة حجز رحلتك من خلال التطبيق بضغطة زر، دون أي تعقيدات.'),
(2, 'We ensure all our drivers are professional and well-trained to guarantee a safe and comfortable journey for passengers.', 'نضمن أن جميع سائقينا محترفين ومدربين بشكل جيد لضمان رحلة آمنة ومريحة للركاب.'),
(2, 'The real-time trip tracking feature allows you to know the location of your car and when it will arrive.', 'تتيح لك خاصية تتبع الرحلة في الوقت الفعلي معرفة موقع سيارتك ومتى ستصل.'),
(2, 'We are committed to providing safe and secure rides, with strict safety measures for every trip.', 'نحن ملتزمون بتوفير رحلات آمنة ومأمونة، مع إجراءات أمان صارمة لكل رحلة.'),
(2, 'We are here to serve you around the clock, whether you need a ride early in the morning or late at night.', 'نحن هنا لخدمتك على مدار الساعة، سواء كنت بحاجة إلى رحلة في الصباح الباكر أو وقت متأخر من الليل.'),
(2, 'We offer competitive and fair prices to ensure excellent value for the rides we provide.', 'نوفر أسعارًا تنافسية وعادلة لضمان قيمة ممتازة للرحلات التي نقدمها.'),
(3, 'Offering integrated services that cover all customer needs in one place.', 'تقديم خدمات متكاملة تغطي كافة احتياجات العملاء في مكان واحد.'),
(3, 'Commitment to continuous development and the addition of new services regularly.', 'الالتزام بالتطوير المستمر وإضافة خدمات جديدة باستمرار.'),
(3, 'Ensuring high quality in all the services we provide, while meeting customer requirements.', 'ضمان جودة عالية في كل ما نقدمه من خدمات، مع مراعاة تلبية متطلبات العملاء.');

-- --------------------------------------------------------

--
-- Table structure for table `products_objectives`
--

CREATE TABLE `products_objectives` (
  `id` int(11) NOT NULL,
  `objective-en` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `objective-ar` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products_objectives`
--

INSERT INTO `products_objectives` (`id`, `objective-en`, `objective-ar`) VALUES
(2, 'At Mishwar, our mission is to enhance the quality of life for our customers by providing exceptional and reliable delivery services. We strive to deliver a delivery experience that exceeds expectations and meets everyone\'s needs efficiently and affordably.', 'مهمتنا في مشوار هي تحسين نوعية الحياة لعملائنا من خلال توفير خدمات توصيل استثنائية وموثوقة. نسعى جاهدين لتقديم تجربة توصيل تفوق التوقعات وتلبي احتياجات الجميع بفعالية وبأسعار معقولة.'),
(2, 'Our vision is to become market leaders in delivery services by excelling in service and sustainable innovation. We aim to achieve this through investing in advanced technologies, developing the skills of our employees, and building strategic partnerships with our customers and the communities we serve.', 'رؤيتنا هي تصبح روادًا في مجال خدمات التوصيل على مستوى السوق من خلال التفوق في الخدمة والابتكار المستدام، وتحقيق ذلك من خلال الاستثمار في تقنيات متقدمة، تطوير مهارات موظفينا، وبناء شراكات استراتيجية مع عملائنا والمجتمعات التي نخدمها.'),
(3, 'To provide a comprehensive range of services that meet all customer needs.', 'تقديم مجموعة خدمات متكاملة تلبي جميع احتياجات العملاء.'),
(3, 'To continuously expand the scope of services offered whenever the opportunity arises.', 'توسيع نطاق الخدمات المقدمة بشكل مستمر كلما توفرت الفرصة.'),
(3, 'To enhance customer trust by offering innovative and comprehensive solutions.', 'تعزيز ثقة العملاء من خلال توفير حلول مبتكرة وشاملة.');

-- --------------------------------------------------------

--
-- Table structure for table `products_programming_languages`
--

CREATE TABLE `products_programming_languages` (
  `pid` int(11) NOT NULL,
  `plid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products_programming_languages`
--

INSERT INTO `products_programming_languages` (`pid`, `plid`) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 2),
(2, 4),
(2, 5),
(3, 1),
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 2),
(2, 4),
(2, 5),
(3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `products_service_badge`
--

CREATE TABLE `products_service_badge` (
  `pid` int(11) NOT NULL,
  `sbid` int(11) NOT NULL,
  `link` text CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products_service_badge`
--

INSERT INTO `products_service_badge` (`pid`, `sbid`, `link`) VALUES
(1, 2, 'https://egcircle.com/'),
(1, 3, 'https://www.figma.com/proto/Qq9XRmWMKmXolqMyocgwIG/Circle?node-id=0-1&viewport=757%2C193%2C0.11&t=hPcNYNpyI87AnRKo-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A211'),
(1, 4, 'https://apps.apple.com/us/app/circle-mart/id6471109804'),
(2, 2, 'https://mishwar.taxi/ar'),
(2, 3, 'https://www.figma.com/proto/CVAZnaILvfa3NRqOta02Oq/%D9%85%D8%B4%D9%88%D8%A7%D8%B1?node-id=0-1&viewport=500%2C306%2C0.05&t=bcGgHjjbcEOYdcLW-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A4'),
(3, 3, 'https://www.figma.com/proto/gceRf6K0pFQNuJWUOhb02e/adhmn?node-id=0-1&viewport=567%2C295%2C0.11&t=Oj8fcL7mlQEe2XCi-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A196'),
(3, 2, 'https://adhmn.com/ar'),
(3, 1, 'https://play.google.com/store/apps/details?id=com.adhmn'),
(3, 4, 'https://apps.apple.com/us/app/%D8%A7%D8%B6%D9%85%D9%86/id1346635159');

-- --------------------------------------------------------

--
-- Table structure for table `programming-languages`
--

CREATE TABLE `programming-languages` (
  `id` int(11) NOT NULL,
  `title` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `programming-languages`
--

INSERT INTO `programming-languages` (`id`, `title`) VALUES
(1, 'PHP'),
(2, 'Laravel'),
(3, 'Flutter'),
(4, 'Android'),
(5, 'Switf'),
(6, 'Figma'),
(7, 'HTML5'),
(8, 'CSS3'),
(9, 'JavaScript'),
(10, 'Adobe Photoshop'),
(11, 'Adobe Illustrator');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` int(11) NOT NULL,
  `title-en` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `description-en` text CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `title-ar` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `description-ar` text CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `title-en`, `description-en`, `title-ar`, `description-ar`) VALUES
(1, 'Mqane App', 'Easily Manage Your Sheep Herd with the \"Maqani\" App  Enhance the management of your sheep herd effortlessly with the \"Maqani\" app. We provide you with a unique experience to record and track your herd’s data in a simple and convenient way, allowing you to focus on the care and development of your sheep. We are here to make managing your herd easy and enjoyable, with features like health data recording, care schedules, and more, all in one app.', 'مقاني', 'إدارة مراح الأغنام بسهولة مع تطبيق \"مقاني\"قم بتحسين إدارة مراح الأغنام الخاصة بك بكل سهولة ويسر باستخدام تطبيق \"مقاني\".نوفر لك تجربة فريدة لتسجيل ومتابعة بيانات مراحك بطريقة سهلة ومريحة، مما يتيح لك التركيز على رعاية وتطوير أغنامك.نحن هنا لجعل إدارة مراحك تجربة سهلة وممتعة، حيث يمكنك تسجيل البيانات الصحية، وجداول الرعاية، والمزيد، كل ذلك من خلال تطبيق واحد.'),
(2, 'Aqarverse', 'AqarVerse is a London based IT Company serving real-estate market and is specialized in offering state-of-the-art technology solutions for urban development and properties’ management professionals, and owns the first fully social real-estate “Super App” platform connecting all stakeholders in the real-estate field together.', 'عقار فيرس', 'عقار فيرسهي شركة تكنولوجيا معلومات مقرها لندن تخدم سوق العقارات ومتخصصة في تقديم حلول تكنولوجية متطورة لمحترفي التنمية الحضرية وإدارة الممتلكات، كما تمتلك أول منصة \"Super App\" عقارية شاملة اجتماعية بالكامل تربط جميع أصحاب المصلحة في مجال العقارات معًا.'),
(3, 'Lak Hadereen', '**Lak Hadereen** is a multi-vendor e-commerce platform aimed at helping Saudi families and startups reach customers faster and achieve appropriate profits and income through the Hadereen platform.', 'كريز', 'طبيق كريز\" هو تطبيق متعدد الفروع مخصص لبيع الخضروات والفواكه. يوفر التطبيق للمستخدمين تجربة تسوق سلسة وممتعة للحصول على منتجات طازجة وعالية الجودة. إليك وصفًا للتطبيق:متعدد الفروع: تطبيق كريز يحتوي على شبكة من الفروع المختلفة المنتشرة في مختلف مناطق المدينة.هذا يسمح للعملاء باختيار أقرب فرع لهم.منتجات طازجة: يتيح التطبيق للمستخدمين الوصول إلى مجموعة متنوعة من الخضروات والفواكه الطازجة والموسمية.سهولة البحث: يمكن للمستخدمين البحث عن المنتجات بسهولة باستخدام وظيفة البحث المدمجة.عروض وخصومات: يتيح التطبيق للمستخدمين الاطلاع على العروض والخصومات الحالية في الفروع المختلفة.سلة التسوق: يمكن للعملاء وضع المنتجات في سلة التسوق الخاصة بهم ومراجعتها قبل الشراء.'),
(4, 'Kreaz', 'Here’s the translation of your description into English:**\"Kreaz App\"** is a multi-branch application dedicated to selling vegetables and fruits. The app provides users with a seamless and enjoyable shopping experience to access fresh and high-quality products. Here\'s a description of the app:- **Multi-Branch:** Kreaz App features a network of various branches spread across different areas of the city, allowing customers to choose the nearest branch to them.- **Fresh Products:** The app offers users access to a wide variety of fresh and seasonal vegetables and fruits.- **Easy Search:** Users can easily search for products using the integrated search function.- **Offers and Discounts:** The app allows users to view current offers and discounts at different branches.- **Shopping Cart:** Customers can add products to their shopping cart and review them before purchasing.', 'كريز', 'موقع كريز هو موقع تعريفي لتطبيق يقدّم لك حديقتك الرقمية للخضروات الطازجة مباشرةً من حقولنا المحلية. من خلال التطبيق، يمكنك استكشاف مجموعة متنوعة من الخضروات الموسمية والطلب بسهولة، مما يضمن لك منتجات طازجة وصحية تصل إلى باب منزلك، مع خدمة توصيل سريعة وعالية الجودة.'),
(5, 'Ditchit', 'Introducing Ditchit - The Ultimate Local Marketplace!Buy, Sell, Ditchit - The Win-Win Marketplace. Ditchit offers a thrilling experience: list in 30 seconds, explore new arrivals daily, and connect with buyers and sellers in a secure community. Build your reputation, find hidden gems, and join millions of users shopping locally!', 'Ditchit', 'موقع ديتش إت الإلكتروني يوفر لك إمكانية البحث عن المنتجات التي تحتاجها وشرائها من خلال التواصل المباشر مع البائع. كما يمكنك بيع ما تريد عبر الموقع من خلال رفعه على المنصة وتلقي العروض من المشترين. يهدف الموقع إلى تسهيل عملية البيع والشراء، مما يوفر تجربة سلسة وآمنة للجميع.'),
(6, 'Jobs In Saudi', 'find you dream jobEasily get job offersIntroducing \"Jobs In Saudi\" - the game-changing app for job seekers in Saudi Arabia. Find your dream job with ease, stay updated with the latest listings, and kickstart your career journey like never before. Join us today and unlock endless possibilities.', 'الوظائف في السعودية', 'ابحث عن وظيفة أحلامك الحصول على عروض العمل بسهولة نقدم لكم \"الوظائف في السعودية\" - التطبيق الذي سيغير قواعد اللعبة للباحثين عن عمل في المملكة العربية السعودية.ابحث عن وظيفة أحلامك بسهولة، وابق على اطلاع بأحدث القوائم، وابدأ رحلتك المهنية كما لم يحدث من قبل.انضم إلينا اليوم وافتح إمكانيات لا حصر لها.'),
(7, 'Solo Q', 'Create your group and start your own activities.', 'Solo Q', 'كون مجموعتك وابدأ نشاطاتك الخاصة'),
(8, 'Rmada', 'An intuitive app designed to efficiently manage associations, enabling streamlined communication, event planning, member management, and financial tracking. It simplifies administrative tasks and enhances collaboration within associations, ensuring smooth and effective operations.', 'رمادا', 'تطبيق سهل الاستخدام مصمم لإدارة الجمعيات بكفاءة، يتيح تحسين التواصل، وتخطيط الفعاليات، وإدارة الأعضاء، وتتبع الشؤون المالية. يبسط المهام الإدارية ويعزز التعاون داخل الجمعيات لضمان سير العمل بسلاسة وفعالية.'),
(9, 'Go Golf', 'Go Golf website is specifically designed for golf enthusiasts, allowing you to easily and quickly book golf training sessions. Through the website, you can browse available training schedules and book appointments that suit you with ease. The site also provides comprehensive information about training locations and course times, making the booking process simple and accessible to everyone, with a focus on providing an enjoyable and rewarding training experience.', 'Go Golf', 'موقع جو جولف الإلكتروني مصمم خصيصًا لعشاق رياضة الجولف، حيث يتيح لك حجز مواعيد تدريبات الجولف بسهولة وسرعة. من خلال الموقع، يمكنك استعراض جداول التدريب المتاحة وحجز المواعيد التي تناسبك بكل سهولة. كما يوفر الموقع معلومات شاملة عن أماكن التدريب وأوقات الدورات، مما يُسهِّل عملية حجز تدريبات الجولف ويجعلها في متناول الجميع، مع التركيز على توفير تجربة تدريبية ممتعة ومثمرة.'),
(10, 'Romoz', 'Ramoz website is designed to facilitate individual participation in supporting the charitable projects offered by the organization. The site allows you to browse a wide range of ongoing charitable projects, where you can choose the project you wish to support. You can then select the donation amount that suits you and complete the payment process easily and securely. Our goal is to make the donation process simple and transparent, enabling everyone to contribute to making a positive impact on the community.', 'رموز', 'موقع رموز الإلكتروني مصمم لتسهيل مشاركة الأفراد في دعم المشاريع الخيرية التي تقدمها المؤسسة. يتيح لك الموقع استعراض مجموعة واسعة من المشاريع الخيرية الجارية، حيث يمكنك اختيار المشروع الذي ترغب في دعمه. ثم يمكنك تحديد مبلغ التبرع المناسب لك وإتمام عملية الدفع بكل سهولة وأمان. هدفنا هو جعل عملية التبرع بسيطة وشفافة، مما يمكن الجميع من المساهمة في إحداث تأثير إيجابي في المجتمع.'),
(11, 'Cool Car', 'Cool car website specializes in offering a wide range of products for vehicles, including insulation materials, glass, cleaning products, and car tools. Whether you\'re looking for extra protection for your vehicle, enhancing its appearance, or maintaining its cleanliness, we have everything you need. The site features high-quality products suitable for all types of vehicles, with a quick and easy shopping experience that allows you to get everything you need to care for your car with ease.', 'Cool Car', 'موقع كول كار الإلكتروني متخصص في تقديم مجموعة متنوعة من المنتجات للمركبات، مثل العوازل، والزجاج، ومنتجات النظافة، وأدوات السيارات. سواء كنت تبحث عن حماية إضافية لمركبتك، أو تحسين مظهرها، أو الحفاظ على نظافتها، ستجد لدينا كل ما تحتاجه. يتميز الموقع بتوفير منتجات عالية الجودة تناسب جميع أنواع المركبات، مع تجربة تسوق سهلة وسريعة تتيح لك الحصول على كل ما تحتاجه للعناية بسيارتك بكل راحة.'),
(12, 'Ditchit', 'DitchIt website allows you to search for the products you need and purchase them through direct communication with the seller. You can also sell what you want on the site by uploading it to the platform and receiving offers from buyers. The site aims to streamline the buying and selling process, providing a smooth and secure experience for everyone.', 'Ditchit', 'موقع ديتش إت الإلكتروني يوفر لك إمكانية البحث عن المنتجات التي تحتاجها وشرائها من خلال التواصل المباشر مع البائع. كما يمكنك بيع ما تريد عبر الموقع من خلال رفعه على المنصة وتلقي العروض من المشترين. يهدف الموقع إلى تسهيل عملية البيع والشراء، مما يوفر تجربة سلسة وآمنة للجميع.'),
(13, 'Dieaya Plus', 'Dieaya Plus website is an informational site for an app aimed at making the shopping process simple and convenient. The site features a range of products that you can purchase and try out. It also allows you to share your feedback and comments on the products after trying them. The goal of the site is to enhance the shopping experience by providing useful information and honest reviews about the products.', 'دعايه بلس', 'موقع دعاية بلس الإلكتروني هو موقع تعريفي لتطبيق يهدف إلى جعل عملية التسوق بسيطة ومريحة. يعرض الموقع مجموعة من المنتجات التي يمكنك شراؤها وتجربتها. كما يتيح لك مشاركة ملاحظاتك وتعليقاتك عن المنتجات بعد تجربتها. هدف الموقع هو تحسين تجربة التسوق من خلال توفير معلومات مفيدة وتعليقات صادقة حول المنتجات.'),
(14, 'Maqani', 'Maqani website is an informational site for an app that allows you to record health information, set up care schedules, and track performance effectively. You can seamlessly integrate your data into one app, keeping you updated on the status of your sheep at all times.', 'مقاني', 'موقع مقاني الإلكتروني هو موقع تعريفي لتطبيق يتيح لك تسجيل المعلومات الصحية، إعداد جداول الرعاية، وتتبع الأداء بشكل فعّال. يمكنك دمج بياناتك بشكل مريح في تطبيق واحد، لتبقى على اطلاع دائم على حالة أغنامك.'),
(15, 'Ynjez', 'Ynjez is a platform that connects freelancers with companies. It allows freelancers to showcase their work and client reviews to build their reputation and attract projects. Companies can add project details and required skills, and receive offers from specialized freelancers within minutes, making it easier to find the right experts.', 'ينجز', 'موقع ينجز هو منصة تربط بين المستقلين والشركات. يتيح للمستقلين عرض أعمالهم وتقييمات العملاء لبناء سمعتهم وجذب المشاريع. كما يمكن للشركات إضافة تفاصيل المشروع والمهارات المطلوبة، واستلام عروض من المستقلين المتخصصين في دقائق، مما يسهل العثور على الخبراء المناسبين.'),
(16, 'Donut land', 'The application aims to facilitate the display of products specific to different branches of companies or stores, allowing users to view and purchase products directly through the app. It can be particularly useful for companies with multiple branches that need a unified platform for marketing and sales.', 'دونات لاند', 'التطبيق يهدف إلى تسهيل عملية عرض المنتجات الخاصة بالفروع المختلفة للشركات أو المتاجر، مما يسمح للمستخدمين بالاطلاع على المنتجات وشرائها مباشرة من خلال التطبيق. يمكن أن يكون مفيدًا بشكل خاص للشركات التي لديها فروع متعددة وتحتاج إلى منصة موحدة للتسويق والبيع.'),
(17, 'Sama', 'The application aims to be a comprehensive platform for home maintenance and repair services, where users can request services such as plumbing, air conditioning, furniture moving, and more. It also allows tenants to submit eviction requests easily and directly.', 'سما الخليج', 'التطبيق يهدف إلى أن يكون منصة شاملة للخدمات المنزلية والصيانة، حيث يمكن للمستخدمين طلب خدمات مثل السباكة، التكييف، نقل الأثاث، وغيرها. كما يتيح للمستأجرين تقديم طلبات إخلاء بشكل سهل ومباشر.'),
(18, 'Cashier (Ragm)', 'The application functions as a digital cashier platform to manage sales and purchase operations in various stores. It allows for adding products, adding customers, issuing and returning invoices, and displaying detailed reports on financial performance and sales.', 'تطبيق (Ragm) كاشير', 'التطبيق يعمل كمنصة كاشير رقمية لإدارة عمليات البيع والشراء في المتاجر المختلفة، حيث يمكن إضافة المنتجات، إضافة العملاء، إصدار واسترجاع الفواتير، وعرض تقارير مفصلة عن الأداء المالي والمبيعات.'),
(19, 'Sportofy', 'The application functions as a platform for booking and renting sports fields and forming teams, allowing users to search for available fields, make direct bookings, create sports teams, and join other teams to participate in matches and tournaments.', 'تطبيق سبورتفاي', 'التطبيق يعمل كمنصة لحجز وتأجير الملاعب الرياضية وتكوين الفرق، حيث يمكن للمستخدمين البحث عن الملاعب المتاحة، الحجز المباشر، تكوين فرق رياضية، والانضمام إلى فرق أخرى للمشاركة في المباريات والبطولات.'),
(20, 'Albayt', 'The application functions as a platform for showcasing and purchasing a wide range of doors, windows, flooring, and gates, making it easy for users to find the products they need for construction and interior renovation.', 'البيت', 'التطبيق يعمل كمنصة لعرض وشراء مجموعة واسعة من الأبواب، الشبابيك، الأرضيات، والبوابات، مما يسهل على المستخدمين العثور على ما يحتاجونه من المنتجات المتعلقة بالبناء والتجديد الداخلي.'),
(21, 'Al Ftoon', 'The application functions as a platform for managing users\' car information and providing details about available car washing services. It allows users to register their cars, find nearby car washes, and book appointments for car washing.', 'الفوتون', 'التطبيق يعمل كمنصة لإدارة معلومات السيارات الخاصة بالمستخدمين وتقديم معلومات حول خدمات غسيل السيارات المتاحة. يتيح للمستخدمين تسجيل سياراتهم، العثور على مغسلات سيارات قريبة، وحجز مواعيد لغسيل سياراتهم.'),
(22, 'WKB', 'WKB website specializes in providing car maintenance services, offering high-quality spare parts for all types of vehicles. Additionally, the site allows you to purchase cars easily and securely. The website is designed to meet your automotive needs, whether related to maintenance or purchasing, through a comprehensive and user-friendly shopping experience.', 'WKB', 'موقع WKB الإلكتروني متخصص في تقديم خدمات صيانة السيارات، حيث يوفر قطع غيار عالية الجودة لجميع أنواع السيارات. بالإضافة إلى ذلك، يمكنك من خلال الموقع شراء سيارات بسهولة وأمان. يهدف الموقع إلى تلبية احتياجاتك المتعلقة بالسيارات، سواء كانت تتعلق بالصيانة أو الشراء، من خلال تجربة تسوق متكاملة وسهلة الاستخدام.'),
(23, 'Shipment', 'The application is a multi-purpose platform that combines showcasing nearby stores and services, supporting home-based businesses, providing parcel delivery services, and booking trips, making it easier for users to access the services and products they need and organize their travel efficiently.', 'Shipment', 'موقع Shipment هو موقع تعريفي لتطبيق آخر يقدم خدمة طلب الطعام وتوصيله مباشرة إلى منزلك. اختر من بين مجموعة متنوعة من المطاعم والأطباق، واطلب ما تشتهيه ليصلك بسرعة وبكل راحة.'),
(24, 'Wasf Al-Ibtikar Tec', 'hnologyWasf Al-Ibtikar Technology is a platform specialized in offering a wide range of digital services, including marketing, graphic design, motion graphics, social media management, website design, and SEO services. The website aims to provide businesses and individuals with comprehensive solutions to enhance their digital presence and achieve greater success in the market.', 'وصف الابتكار Technology', 'موقع وصف الابتكار Technology هو منصة متخصصة في تقديم مجموعة واسعة من الخدمات الرقمية، بما في ذلك خدمات التسويق، تصميم الجرافيك، الموشن جرافيك، إدارة وسائل التواصل الاجتماعي، تصميم المواقع، وخدمات تحسين محركات البحث (SEO). يهدف الموقع إلى تزويد الشركات والأفراد بحلول متكاملة لتعزيز حضورهم الرقمي وتحقيق نجاح أكبر في السوق.'),
(25, 'Kabbut', 'The application functions as a platform for coordinating furniture moving and car lifting services, making it easier for users to organize these services efficiently. It aims to enhance the moving and lifting experience by providing flexible and easy-to-use options.', 'كبوت', 'موقع كبوت هو موقع تعريفي بتطبيق يوفر خدمات نقل الأثاث وونش السيارة بكل سهولة وأمان. نحن هنا لجعل تجربة نقل الأثاث والبضائع الثقيلة سلسة ومريحة، مع ضمان أعلى مستويات الأمان والراحة لعملائنا'),
(26, 'Msahat absher', 'The application functions as a comprehensive platform for property and real estate management, allowing property owners to add and manage their properties, tenants to request rentals or maintenance, and real estate agents to manage leasing processes and mediation between parties.', 'مساحات أبشر', 'التطبيق يعمل كمنصة متكاملة لإدارة الممتلكات والعقارات، مما يسمح لمالكي العقارات بإضافة وإدارة ممتلكاتهم، للمستأجرين بطلب تأجير أو صيانة العقارات، وللسماسرة بإدارة عمليات التأجير والوساطة بين الأطراف المختلفة.'),
(27, 'Spare IN', 'The application serves as a platform that connects buyers and sellers of auto parts, making it easier for users to search for the parts they need, whether new or used, and purchase them directly through the app.', 'سبير إن', 'التطبيق يعمل كمنصة تجمع بين المشترين والبائعين لقطع غيار السيارات، مما يسهل على المستخدمين البحث عن قطع الغيار التي يحتاجونها، سواء كانت جديدة أو مستعملة، وشرائها مباشرة من خلال التطبيق.'),
(28, 'Adhmn', 'تطبيق شامل يهدف إلى تسهيل الحصول على خدمات الصيانة المنزلية، من خلال ربط المستخدمين بفنيين محترفين.', 'اضمن', 'تطبيق شامل يهدف إلى تسهيل الحصول على خدمات الصيانة المنزلية، من خلال ربط المستخدمين بفنيين محترفين.'),
(29, 'Elragy', 'تطبيق مخصص لتقديم خدمات الصيانة الفورية للمنازل والشركات، مع إمكانية شراء مستلزمات الصيانة من خلال نفس المنصة. يهدف إلى تسهيل الوصول لفنيين موثوقين وشراء الأدوات اللازمة بجودة مضمونة وسرعة تنفيذ.', 'الراجى', 'تطبيق مخصص لتقديم خدمات الصيانة الفورية للمنازل والشركات، مع إمكانية شراء مستلزمات الصيانة من خلال نفس المنصة. يهدف إلى تسهيل الوصول لفنيين موثوقين وشراء الأدوات اللازمة بجودة مضمونة وسرعة تنفيذ.'),
(30, 'Jay', 'تطبيق يتكون من تطبيقين منفصلين، أحدهما مخصص للسائقين والآخر للعملاء، لتوفير تجربة متكاملة وسلسة في مجال خدمات النقل والتوصيل.', 'جاى', 'تطبيق يتكون من تطبيقين منفصلين، أحدهما مخصص للسائقين والآخر للعملاء، لتوفير تجربة متكاملة وسلسة في مجال خدمات النقل والتوصيل.'),
(31, 'Meshwar', 'تطبيق يقدم خدمات التوصيل حيث يصبح السفر أكثر يسرًا وراحة.', 'مشوار', 'تطبيق يقدم خدمات التوصيل حيث يصبح السفر أكثر يسرًا وراحة.'),
(32, 'Nedaa', 'منصة تجارة إلكترونية متعددة البائعين، تهدف إلى مساعدة الأسر السعودية والمشاريع الناشئة للوصول إلى العملاء بشكل أسرع وتحقيق الأرباح والدخل المناسب.', 'نِدا', 'منصة تجارة إلكترونية متعددة البائعين، تهدف إلى مساعدة الأسر السعودية والمشاريع الناشئة للوصول إلى العملاء بشكل أسرع وتحقيق الأرباح والدخل المناسب.'),
(33, 'Gooly', 'تطبيق \"گوولي – Gooly\" هو منصة رياضية مبتكرة تُسهّل على المستخدمين في العراق حجز الملاعب الرياضية وشراء المستلزمات الرياضية، بالإضافة إلى متابعة آخر أخبار الدوريات المحلية والعالمية.', 'گوولي', 'تطبيق \"گوولي – Gooly\" هو منصة رياضية مبتكرة تُسهّل على المستخدمين في العراق حجز الملاعب الرياضية وشراء المستلزمات الرياضية، بالإضافة إلى متابعة آخر أخبار الدوريات المحلية والعالمية.'),
(34, 'Almanasah Alaqaria', 'تطبيق ذكي لبيع، شراء، وتأجير العقارات، مع إمكانية إدارة أملاكك باحترافية.', 'المنصة العقارية', 'تطبيق ذكي لبيع، شراء، وتأجير العقارات، مع إمكانية إدارة أملاكك باحترافية.'),
(35, 'Velora', 'تطبيق مبتكر يتيح للمستخدمين متابعة أسعار العملات الأجنبية، المعادن ، والعملات الرقمية بشكل لحظي مع تحديثات فورية وتنبيهات مخصصة.', 'Velora', 'تطبيق مبتكر يتيح للمستخدمين متابعة أسعار العملات الأجنبية، المعادن ، والعملات الرقمية بشكل لحظي مع تحديثات فورية وتنبيهات مخصصة.'),
(36, 'Pharma Tech', 'تطبيق هو الحل الأمثل لتوصيل الطلبيات من الوكلاء إلى الصيدليات بسرعة وكفاءة. يتيح التطبيق للمندوبين استلام الطلبات من الوكيل، متابعة تفاصيل التوصيل، وتحديث حالة الطلب حتى التسليم. يتميز بواجهة سهلة الاستخدام، إشعارات فورية، ونظام تتبع لضمان وصول الطلبات بدقة وفي الوقت المحدد.', 'فارما تك', 'تطبيق هو الحل الأمثل لتوصيل الطلبيات من الوكلاء إلى الصيدليات بسرعة وكفاءة. يتيح التطبيق للمندوبين استلام الطلبات من الوكيل، متابعة تفاصيل التوصيل، وتحديث حالة الطلب حتى التسليم. يتميز بواجهة سهلة الاستخدام، إشعارات فورية، ونظام تتبع لضمان وصول الطلبات بدقة وفي الوقت المحدد.'),
(37, 'Tmulty', 'Tmulty is a comprehensive Arabic marketplace for buying and selling microservices. It allows users to offer and explore a wide range of microservices across various fields. The site aims to provide an effective platform that connects service providers with clients, enhancing collaboration opportunities and contributing to achieving goals efficiently.', 'Tmulty', 'Tmulty هو سوق عربي متكامل لبيع وشراء الخدمات المصغرة. يتيح للمستخدمين تقديم واستكشاف مجموعة متنوعة من الخدمات المصغرة في مجالات متعددة. يهدف الموقع إلى توفير منصة فعالة تربط بين مقدمي الخدمات والعملاء، مما يعزز فرص التعاون ويسهم في تحقيق الأهداف بكفاءة عالية.'),
(38, 'Ride-Scanner', 'Ride-Scanner provides an overview of our app, which aims to offer affordable and timely transportation options for passengers. The app seeks to revolutionize passenger transport services by making them faster and more enjoyable. With our app, you\'ll experience comfortable and efficient transportation that meets your daily needs.', 'Ride-Scanner', 'موقع Ride-Scanner يقدم نظرة تعريفية لتطبيقنا الذي يهدف إلى توفير خيارات نقل ميسورة التكلفة وفي الوقت المناسب للركاب. يسعى التطبيق إلى إحداث ثورة في خدمة نقل الركاب من خلال جعلها أسرع وأكثر متعة. مع تطبيقنا، ستتمتع بتجربة نقل مريحة وفعالة تواكب احتياجاتك اليومية.'),
(39, 'Spare In', 'Spare In provides an overview of the app, which is the perfect place to find car parts with ease and convenience. With a wide range of approved stores offering their products through the app, you can browse and select what you need with complete ease and comfort.', 'سبير ان', 'موقع Spare In يقدم نظرة تعريفية للتطبيق الذي يُعد المكان الأمثل للعثور على قطع الغيار لسيارتك بسهولة ويسر. مع مجموعة واسعة من المتاجر المعتمدة التي تقدم منتجاتها عبر التطبيق، يمكنك تصفح واختيار ما تحتاجه بكل سهولة وراحة.'),
(40, 'Tatawer', 'Tatawer is a site that features a large team of highly skilled contractors to meet all your construction service needs. Our experienced team is dedicated to bringing your project vision to life and delivering exceptional results.', 'تطوير', 'موقع تطوير الذي يمتلك مجموعة كبيرة من المقاولين ذوي المهارات الفائقة. لتلبية جميع احتياجات خدمات البناء من خلال فريق ذو خبرة عالية، يكرّس جهوده لتحقيق رؤية مشروعك وتحقيق نتائج متميزة.'),
(41, 'Qanoni', 'Qanoni aims to simplify your legal practice through our comprehensive law firm management system. From client management to document handling, we provide you with all the tools you need. Streamline case management, track deadlines, and collaborate seamlessly. Our system helps you follow your cases from start to finish with efficiency and effectiveness.', 'قانوني', 'موقع قانوني يهدف إلى تبسيط ممارستك القانونية من خلال نظامنا الشامل لإدارة مكاتب المحاماة. من إدارة العملاء إلى التعامل مع المستندات، حيث يقدم لك جميع الأدوات التي تحتاجها. قم بتبسيط إدارة الحالات، وتتبع المواعيد النهائية، والتعاون بسلاسة. يساعدك نظامنا على متابعة قضاياك من البداية إلى النهاية بكفاءة وفعالية.'),
(42, 'Sama Al-Khaleej Rea', 'l EstateSama Al-Khaleej Real Estate provides an overview of our app, which aims to offer high-quality maintenance services for both rented and non-rented apartments, ensuring tenant comfort. The app focuses on providing effective and prompt maintenance solutions, enhancing the living experience and ensuring the excellent upkeep of apartments.', 'سما الخليج للعقارات', ' صيانة فعّالة وسريعة، مما يساهم في تحسين تجربة الإقامة ويضمن الحفاظ على جودة الشقق بشكل ممتاز.'),
(43, 'Council of NGOs', 'Council of NGOs website provides the opportunity to evaluate the institutional capacity tool for NGOs, helping to enhance performance efficiency and achieve developmental goals. Through the website, organizations can benefit from a comprehensive assessment of their institutional capacities, contributing to improved management and the enhancement of services offered to the community.', 'مجلس الجمعيات الاهليه', 'يتيح موقع مجلس الجمعيات الأهلية فرصة تقييم أداة القدرات المؤسسية للجمعيات الأهلية، مما يساعد على تعزيز كفاءة الأداء وتحقيق الأهداف التنموية. من خلال الموقع، يمكن للجمعيات الاستفادة من تقييم شامل لقدراتها المؤسسية، مما يساهم في تحسين الإدارة والارتقاء بالخدمات المقدمة للمجتمع.'),
(44, 'Datax', 'Datax offers online courses led by specialized experts, allowing you to access a wide range of training programs anytime and anywhere. We strive to provide flexible and easily accessible education, enabling you to learn at your own pace and with the highest quality standards.', 'Datax', 'يقدم موقع Datax كورسات أونلاين بإشراف خبراء متخصصين، حيث يمكنك الوصول إلى مجموعة واسعة من الدورات التدريبية في أي وقت ومن أي مكان. نسعى لتوفير تعليم مرن وسهل الوصول، مما يتيح لك التعلم وفقًا لجدولك الخاص وبأعلى مستويات الجودة.'),
(45, 'Balaconah', 'Balaconah is a platform aimed at inviting advertising agencies to participate in a football tournament. We offer a unique opportunity to compete and enjoy an exciting sporting atmosphere, where creativity meets sports in a fun and challenging environment.', 'بلكونه', 'موقع بلكونه هو منصة تهدف إلى دعوة وكالات الدعاية والإعلان للمشاركة في بطولة كرة القدم. نقدم فرصة مميزة للتنافس والتمتع بجو رياضي حماسي، حيث يجتمع الإبداع مع الرياضة في أجواء مليئة بالمتعة والتحدي.'),
(46, 'Home master plan', 'The application functions as a platform for managing property maintenance operations, where users can request maintenance services, track request statuses, and manage services related to building and facility upkeep.', 'Home master plan', 'التطبيق يعمل كمنصة لإدارة عمليات صيانة العقارات، حيث يمكن للمستخدمين طلب خدمات الصيانة، متابعة حالة الطلبات، وإدارة الخدمات المتعلقة بصيانة المباني والمرافق.'),
(47, 'Sada', 'The application functions as a platform for managing the maintenance of communication and technology systems, allowing users to request maintenance and repair services for PBXs, cameras, and networks, track the status of requests, and manage services related to these systems.', 'صدى تيليكوم', 'التطبيق يعمل كمنصة لإدارة صيانة أنظمة الاتصالات والتكنولوجيا، حيث يمكن للمستخدمين طلب خدمات صيانة وإصلاح للسنترالات، الكاميرات، والشبكات، وتتبع حالة الطلبات وإدارة الخدمات المتعلقة بهذه الأنظمة.'),
(48, 'Dr Car', 'The application functions as a platform for requesting car washing services, where users can choose the types of services they need, specify their location, and schedule a convenient time for their car to be washed by a service provider.', 'دكتور كار (Dr Car)', 'التطبيق يعمل كمنصة لطلب خدمات غسيل السيارات، حيث يمكن للمستخدمين اختيار أنواع الخدمات المطلوبة، تحديد موقعهم، وتحديد موعد مناسب لغسيل سياراتهم من قبل مقدم الخدمة.'),
(49, 'Extend', 'Extend website aims to invite everyone to join the Extend event, where we share stories, inspire motivation, and engage in conversations to envision new horizons for the future. Join us on this journey filled with inspiration and ambition to explore limitless possibilities and plan for a bright future.', 'اكستند', 'موقع اكستند يهدف إلى دعوة الجميع للانضمام إلى حفل اكستند، حيث نسرد القصص، ونشحذ الهمة، ونتبادل الحديث لرسم آفاق جديدة للمستقبل. انضم إلينا في هذه الرحلة المليئة بالإلهام والطموح لاستكشاف الإمكانيات اللامحدودة والتخطيط لمستقبل مشرق.'),
(50, 'Infinity', 'At Infinity We develop &amp; offer next-generation Medical services tailored just for your exact needs, to take you and your employees to the ultimate state of wellbeing.', 'Infinity', 'موقع Infinity هو موقع تعريفي لتطبيق يقدم خدمات طبية من الجيل القادم، مصممة خصيصًا لتلبية احتياجاتك المحددة. يهدف التطبيق إلى تعزيز رفاهيتك ورفاهية موظفيك من خلال تقديم حلول صحية متقدمة تضمن لك الوصول إلى حالة مثالية من الصحة والعافية.'),
(51, 'Extend Academy', 'Extend Academy website aims to empower the next generation of creative marketers in the Middle East. Through advanced academic programs in marketing, the site seeks to shape marketers who are connected to their culture and driven by their creativity.', 'اكستند الاكديميه', 'يهدف موقع اكستند الاكديميه إلى تمكين الجيل القادم من المسوقين المبدعين في منطقة الشرق الأوسط. من خلال برامج أكاديمية متقدمة في التسويق، يسعي الموقع إلى تشكيل مسوقين مرتبطين بثقافتهم ومُحفَّزين بإبداعاتهم.'),
(52, 'Zeroonez', 'Zeroonez offers comprehensive solutions for website development, mobile app creation, and graphic design using the latest technologies. It aims to turn ideas into reality and helps you stand out in the world of the internet and apps. Whether you\'re looking for innovative designs, professional websites, or custom apps, we\'re here to support your digital success and help you achieve your goals with distinction.', 'Zeroonez', 'موقع Zeroonez يقدم حلولًا متكاملة لتطوير المواقع الإلكترونية، تطبيقات الهواتف الذكية، وتصميم الجرافيك باستخدام أحدث التقنيات. يسعى لتحويل الافكار إلى واقع ملموس، ويساعدك على التميز في عالم الإنترنت والتطبيقات. سواء كنت تبحث عن تصميم مبتكر، موقع احترافي، أو تطبيق مخصص، نحن هنا لدعم نجاحك الرقمي وتحقيق أهدافك بتميز.'),
(53, 'Masader', 'Masader provides the best trained and skilled workforce according to the highest international standards while meeting client needs. We strive to deliver high-quality recruitment solutions that meet job market demands, ensuring the provision of exceptional talents capable of achieving success across various sectors.', 'مصادر', 'يعمل موقع مصادر على توفير أفضل العمالة المدربة والماهرة وفقًا لأعلى المعايير الدولية وتلبية احتياجات العملاء. نسعى جاهدين لتقديم حلول توظيف عالية الجودة تلبي متطلبات سوق العمل وتضمن توفير كفاءات متميزة وقادرة على تحقيق النجاح في مختلف القطاعات.'),
(54, 'Rawaef Business', 'Rawaef Business aims to simplify procedures and enhance the convenience of our clients. The center is distinguished by being open 24/7, ensuring continuous support and services with the highest level of comfort and efficiency.', 'روافد الاعمال', 'موقع روافد الاعمال يهدف إلى تبسيط الإجراءات وتسهيل المعيشة لعملائنا. يتميز مركز آمر بكونه مفتوحًا على مدار الساعة طوال أيام الأسبوع، مما يضمن تقديم الدعم والخدمات بشكل مستمر وبأعلى مستوى من الراحة والكفاءة.'),
(55, 'Usos Elengaz', 'تطبيق متخصص في استقدام وتأجير العمالة من مختلف الدول لتلبية احتياجات الأفراد أو المؤسسات.', 'اسس الانجاز للاستقدام', 'تطبيق متخصص في استقدام وتأجير العمالة من مختلف الدول لتلبية احتياجات الأفراد أو المؤسسات.'),
(56, 'Syantko', 'تطبيق لإدارة عمليات الصيانة والربط بين العميل ومزود الخدمة والفنيين.', 'صيانتكو', 'تطبيق لإدارة عمليات الصيانة والربط بين العميل ومزود الخدمة والفنيين.'),
(57, 'Ride Scanner', 'منصة مبتكرة تهدف إلى تسهيل عملية البحث عن خدمات النقل المختلفة، مثل سيارات الأجرة وخدمات التوصيل، من خلال جمع خيارات متعددة في مكان واحد.', 'Ride Scanner', 'منصة مبتكرة تهدف إلى تسهيل عملية البحث عن خدمات النقل المختلفة، مثل سيارات الأجرة وخدمات التوصيل، من خلال جمع خيارات متعددة في مكان واحد.'),
(58, 'Khedmty', 'تطبيق يجمع بين الباحثين عن قطع الغيار وبين البائعين لتسهيل عملية الحصول على قطع غيار لسيارتك.', 'خدمتى', 'تطبيق يجمع بين الباحثين عن قطع الغيار وبين البائعين لتسهيل عملية الحصول على قطع غيار لسيارتك.'),
(59, 'عشير', 'منصة إلكترونية تتيح للمستخدمين إضافة عقاراتهم الخاصة للإيجار، سواء كانت إدارية أو تجارية أو سكنية، مما يسهل على الآخرين الاطلاع عليها والتواصل مع المالكين.', 'عشير', 'منصة إلكترونية تتيح للمستخدمين إضافة عقاراتهم الخاصة للإيجار، سواء كانت إدارية أو تجارية أو سكنية، مما يسهل على الآخرين الاطلاع عليها والتواصل مع المالكين.'),
(60, 'Steel Beams', 'موقع الكترونى لشركة الجسور الحديدة للإنشاءات المحدودة.', 'الجسور الحديدية', 'موقع الكترونى لشركة الجسور الحديدة للإنشاءات المحدودة.'),
(61, 'Shroog', 'موقع الكترونى لواحده من اكبر اطباء تجميل و زراعة الاسنان بالشرق الاوسط.', 'Shroog', 'موقع الكترونى لواحده من اكبر اطباء تجميل و زراعة الاسنان بالشرق الاوسط.'),
(62, '7aser', 'موقع الكترونى لشركة حَصِير العقارية ، شركة مساهمة سعودية مقفلة هي واحدة من أكبر شركات التطوير العقاري السكني في المملكة العربية السعودية بأعلى معاير الجودة.', 'حصير', 'موقع الكترونى لشركة حَصِير العقارية ، شركة مساهمة سعودية مقفلة هي واحدة من أكبر شركات التطوير العقاري السكني في المملكة العربية السعودية بأعلى معاير الجودة.'),
(63, 'Nawat Medical', 'موقع الكترونى لشركة نواة الطبية هي إحدى الشركات الرائدة في توريد الأجهزة والمعدات واللوازم المخبرية والطبية والجراحية وأجهزة التصوير، بالإضافة إلى الأدوية، في المملكة العربية السعودية.', 'نواة الطب', 'موقع الكترونى لشركة نواة الطبية هي إحدى الشركات الرائدة في توريد الأجهزة والمعدات واللوازم المخبرية والطبية والجراحية وأجهزة التصوير، بالإضافة إلى الأدوية، في المملكة العربية السعودية.'),
(64, 'Circle', 'عالم كامل من التسوّق على بُعد نقرة نحن تطبيق للتسوق فريد من نوعه، نوفر لك جميع المواد الغذائية والسلع الإستهلاكية، حيث نتيح لك طلب احتياجات منزلك من خضروات وفاكهة، منتجات البقالة، ألبان وجبن، لحوم ودواجن طازجة، المجمدات بأنواعها، التسالي، المخبوزات والحلويات، المنظفات، منتجات العناية بالأطفال، منتجات العناية الشخصية، أطعمة الحيوانات الأليفة، كل هذا وأكثر في مكان واحد بالقرب منك فقط على بُعد نقرة حمل التطبيق واستمتع بتجربة توصيل سريعة لاحتياجاتك تصلك أينما كُنت.', 'Circle', 'عالم كامل من التسوّق على بُعد نقرة نحن تطبيق للتسوق فريد من نوعه، نوفر لك جميع المواد الغذائية والسلع الإستهلاكية، حيث نتيح لك طلب احتياجات منزلك من خضروات وفاكهة، منتجات البقالة، ألبان وجبن، لحوم ودواجن طازجة، المجمدات بأنواعها، التسالي، المخبوزات والحلويات، المنظفات، منتجات العناية بالأطفال، منتجات العناية الشخصية، أطعمة الحيوانات الأليفة، كل هذا وأكثر في مكان واحد بالقرب منك فقط على بُعد نقرة حمل التطبيق واستمتع بتجربة توصيل سريعة لاحتياجاتك تصلك أينما كُنت.'),
(65, 'Star Reach', 'تطبيق ذكي يربط بين الأفراد أو الشركات الراغبين في الإعلان، وبين المؤثرين والمشاهير الذين يمكنهم تنفيذ الحملات الترويجية. تم تصميم التطبيق ليُسهل على المستخدم طلب عرض سعر وتنظيم تعاون إعلاني احترافي بكل سهولة وسرعة.', 'Star Reach', 'تطبيق ذكي يربط بين الأفراد أو الشركات الراغبين في الإعلان، وبين المؤثرين والمشاهير الذين يمكنهم تنفيذ الحملات الترويجية. تم تصميم التطبيق ليُسهل على المستخدم طلب عرض سعر وتنظيم تعاون إعلاني احترافي بكل سهولة وسرعة.'),
(66, 'EXZT', 'طبيق ذكي يوفّر مجموعة شاملة من خدمات السيارات في مكان واحد، ويهدف إلى تسهيل حياة مالكي المركبات من خلال توفير حلول سريعة، احترافية، وسهلة الاستخدام.', 'EXZT', 'طبيق ذكي يوفّر مجموعة شاملة من خدمات السيارات في مكان واحد، ويهدف إلى تسهيل حياة مالكي المركبات من خلال توفير حلول سريعة، احترافية، وسهلة الاستخدام.'),
(67, 'Eagle POS', 'نظام متكامل لإدارة نقاط البيع، يهدف إلى تسهيل عمليات البيع، تحصيل الأموال، وإدارة بيانات العملاء بشكل احترافي ودقيق.', 'Eagle POS', 'نظام متكامل لإدارة نقاط البيع، يهدف إلى تسهيل عمليات البيع، تحصيل الأموال، وإدارة بيانات العملاء بشكل احترافي ودقيق.'),
(68, 'Elfiltar', 'التطبيق الاول فى الوطن العربى متخصص في خدمات الفلاتر ومجال تصفية وتنقية المياه، يهدف إلى تقديم حلول مبتكرة وفعّالة لتحسين جودة المياه في المنازل والمكاتب.', 'الفلتر', 'التطبيق الاول فى الوطن العربى متخصص في خدمات الفلاتر ومجال تصفية وتنقية المياه، يهدف إلى تقديم حلول مبتكرة وفعّالة لتحسين جودة المياه في المنازل والمكاتب.'),
(69, 'Liv', 'هو تطبيق يتيح للمستخدمين طلب الطعام بكل سهولة من خلال الهاتف المحمول.', 'Liv', 'هو تطبيق يتيح للمستخدمين طلب الطعام بكل سهولة من خلال الهاتف المحمول.'),
(70, 'Maison Care', 'منصة متخصصة في تقديم خدمات العناية الشخصية، مثل العناية بالشعر، البشرة، والجسم، عبر فريق متخصص يقدم خدمات مخصصة حسب احتياجات العميل.', 'Maison Care', 'منصة متخصصة في تقديم خدمات العناية الشخصية، مثل العناية بالشعر، البشرة، والجسم، عبر فريق متخصص يقدم خدمات مخصصة حسب احتياجات العميل.'),
(71, 'Weekly Test', 'تطبيق لاختبارات الطلاب يتيح للطلاب أداء اختبارات إلكترونية، ويسمح للمدرسين بإعداد ومتابعة نتائج الاختبارات بسهولة.', 'Weekly Test', 'تطبيق لاختبارات الطلاب يتيح للطلاب أداء اختبارات إلكترونية، ويسمح للمدرسين بإعداد ومتابعة نتائج الاختبارات بسهولة.'),
(72, 'Wateen', 'تطبيق مخصص لحجز مواعيد الأطباء بطريقة سهلة وسريعة.', 'Wateen', 'تطبيق مخصص لحجز مواعيد الأطباء بطريقة سهلة وسريعة.'),
(73, 'Khedmaty', 'Khedmatyoffers the best car spare parts along with high-quality maintenance services. We are committed to providing reliable spare parts and meticulous maintenance services to ensure excellent performance for your car and to maintain its efficiency for the longest possible time.', 'خدمتي', 'موقع خدمتي يقدم أفضل قطع الغيار للسيارات مع خدمة صيانة عالية الجودة. نحرص على توفير قطع غيار موثوقة وخدمات صيانة متقنة لضمان أداء ممتاز لسيارتك والحفاظ على كفاءتها لأطول فترة ممكنة.'),
(74, 'Zelz', 'Zelz offers high-quality products for cycling and hiking. We are dedicated to providing equipment and apparel that meet your needs, ensuring a comfortable and safe experience while enjoying your favorite outdoor activities.', 'Zelz', 'موقع Zelz يقدم منتجات عالية الجودة لركوب الدراجات والمشي لمسافات طويلة. نحرص على توفير المعدات والملابس التي تلبي احتياجاتك وتضمن لك تجربة مريحة وآمنة أثناء ممارسة أنشطتك المفضلة في الهواء الطلق.'),
(75, 'Almutlak Filters', 'Almutlak Filters provides high-quality air and oil filters for cars, with a commitment to excellence and customer satisfaction. We focus on offering superior products to ensure your vehicle\'s optimal performance and strive to meet your needs with the highest level of service and quality.', 'فلاتر المطلق', 'موقع فلاتر المطلق هو مزود لمرشحات الهواء والزيت عالية الجودة للسيارات، مع التزام بالتميز وإرضاء العملاء. نحن نحرص على تقديم منتجات متفوقة لضمان أداء ممتاز لسيارتك، ونسعى جاهدين لتلبية احتياجاتك بأعلى مستوى من الخدمة والجودة.'),
(76, 'Kabbut', 'Kabbut is an overview of an app that provides furniture moving and car towing services with ease and safety. We are here to make the experience of moving furniture and heavy goods smooth and comfortable, ensuring the highest levels of safety and convenience for our customers.', 'كبوت', 'موقع كبوت هو موقع تعريفي بتطبيق يوفر خدمات نقل الأثاث وونش السيارة بكل سهولة وأمان. نحن هنا لجعل تجربة نقل الأثاث والبضائع الثقيلة سلسة ومريحة، مع ضمان أعلى مستويات الأمان والراحة لعملائنا'),
(77, '15s meals', '15s meals is the largest account for creating and sharing food recipes in the Arab world. We offer a wide range of innovative and delicious recipes that cater to all tastes, focusing on presenting new and unique ideas for cooking that blend traditional and modern flavors.', '15s meals', 'موقع 15s meals هو أكبر حساب لابتكار وتقديم وصفات الطعام في العالم العربي. نحن نقدم مجموعة واسعة من الوصفات المبتكرة والشهية التي تلبي أذواق الجميع، مع التركيز على تقديم أفكار جديدة ومميزة لطهي الأطعمة التي تجمع بين التقليدية والعصرية.'),
(78, 'Albarah market', 'Albarah market offers the finest quality halal meats, organic products, and a wide range of food items. We are committed to providing high-quality products that meet your needs and ensure a premium culinary experience.', 'سوق البراح', 'موقع سوق البراح يقدم أجود أنواع اللحوم الحلال، والمنتجات العضوية، ومجموعة واسعة من المواد الغذائية. نحن ملتزمون بتوفير منتجات عالية الجودة تلبي احتياجاتك وتضمن تجربة طعام متميزة.'),
(79, 'Hadreen', 'Hadreen is an introductory site for an app that serves as a multi-vendor e-commerce platform. It aims to help Saudi families and startups reach customers more quickly and achieve suitable profits and income. Through the Hadreen platform, we provide an effective solution to support business growth and expand market reach.', 'حاضرين', 'موقع حاضرين هو موقع تعريفي بتطبيق عبارة عن منصة تجارة إلكترونية متعددة البائعين، يهدف إلى مساعدة الأسر السعودية والمشاريع الناشئة على الوصول إلى العملاء بشكل أسرع وتحقيق الأرباح والدخل المناسب. نقدم من خلال منصة حاضرين حلاً فعالاً لدعم نمو الأعمال التجارية وتوسيع نطاق وصولها في السوق.'),
(80, 'Sales Men', 'Sales Men is an introductory site for Sales Men app, which provides the tools needed to make sales representative management easier than ever. The app hosts all suppliers and companies, facilitating relationship management and enhancing performance with efficiency and effectiveness.', 'Sales Men', 'موقع Sales Men هو موقع تعريفي بتطبيق Sales Men يقدم الأدوات اللازمة لجعل إدارة ممثلي المبيعات أسهل من أي وقت مضى. التطبيق يستضيف جميع الموردين والشركات، مما يسهل إدارة العلاقات وتحسين الأداء بكل كفاءة وفعالية.'),
(81, 'Tips N touch', 'Tips N Touch is an introductory site for the Tips N Touch app, which offers a selection of distinctive flowers and wonderful gifts. You can shop easily and receive secure delivery to ensure your choices reach your loved ones on time and with the highest quality.', 'Tips N touch', 'موقع Tips N touch هو موقع تعريفي بتطبيق يقدم تشكيلات مميزة من الزهور والهدايا الرائعة. يمكنك التسوق بسهولة والحصول على توصيل آمن لضمان وصول اختياراتك إلى أحبائك في الوقت المحدد وبأعلى جودة.'),
(82, '3M', '3M is a website that offers a wide range of top car care brands under one roof, including products for car care such as window films, paint protection films, paint and polishing products, and window building solutions.', '3M', '3M هو موقع ويب يقدم مجموعة واسعة من أفضل العلامات التجارية للعناية بالسيارات تحت سقف واحد، بما في ذلك منتجات العناية بالسيارات مثل أفلام النوافذ، وأفلام حماية الطلاء، ومنتجات الطلاء والتلميع، وحلول بناء النوافذ.'),
(83, 'Silicon', 'Silicon provides an overview of the advanced app that allows you to access comprehensive banking services via mobile phone. With our app, you can manage your accounts, make transfers, pay bills, and view your financial data with ease and security, from anywhere and at any time.', 'سيليكون', 'موقع سيليكون يقدم نظرة تعريفية للتطبيق المتطور الذي يتيح لك الوصول إلى خدمات مصرفية متكاملة عبر الهاتف المحمول. مع تطبيقنا، يمكنك إدارة حساباتك، إجراء التحويلات، دفع الفواتير، والاطلاع على بياناتك المالية بكل سهولة وأمان من أي مكان وفي أي وقت.'),
(84, 'Asus Al Injaz', 'Asus Al Injaz offers recruitment services with a creative touch, aiming to transform homes into vibrant and happy places. We provide exceptional services that meet your needs innovatively, contributing to creating a comfortable and joyful home environment.', 'اسس لانجاز للاستقدام', 'موقع اسس لانجاز للاستقدام يقدم خدمات الاستقدام بروح إبداعية، حيث نهدف إلى تحويل البيوت إلى أماكن تنبض بالحياة والسعادة. نحن نعمل على توفير خدمات متميزة تلبي احتياجاتك بشكل مبتكر، مما يساهم في خلق بيئة منزلية مريحة وسعيدة.'),
(85, 'Siulah', 'Siulah is a community of technology enthusiasts dedicated to providing a unique shopping experience. We offer a wide range of the latest technological innovations, allowing you to explore and purchase products that satisfy your passion for cutting-edge technology at the best prices.', 'سيوله', 'موقع سيوله هو مجتمع من عشاق التكنولوجيا مخصص لتقديم تجربة تسوق فريدة من نوعها. نحن نقدم مجموعة واسعة من أحدث الابتكارات التكنولوجية، مما يتيح لك استكشاف وشراء المنتجات التي تلبي شغفك بأحدث التقنيات وبأفضل الأسعار.'),
(86, 'Car finder', 'Car Finder specializes in selling new cars from one or more manufacturers, as well as used cars from a variety of sources. We offer a wide range of options to meet your needs, ensuring quality and diversity in everything we provide.', 'Car finder', 'موقع Car finder يختص ببيع السيارات الجديدة من مصنع واحد أو أكثر، بالإضافة إلى السيارات المستعملة من مجموعة متنوعة من المصادر. نقدم لك مجموعة واسعة من الخيارات لتلبية احتياجاتك، مع ضمان الجودة والتنوع في كل ما نقدمه.'),
(87, 'Al-Nahdi Family Off', 'iceAl-Nahdi Family Office is an introductory site for a trusted family office that collaborates with our partners to apply best practices in our areas of operation. We are committed to achieving the family\'s ambitions, fostering institutional growth, and ensuring long-term sustainability.', 'مكتب عائله النهدي', ' المؤسسي، وضمان استدامته على المدى الطويل.'),
(88, 'Prainsa', 'Prainsa specializes in the design and production of ready-mix concrete, providing comprehensive solutions to meet the needs of construction projects. We focus on delivering high-quality concrete products, designed according to the latest standards and requirements, to ensure optimal results for your construction endeavors.', 'برينسا', 'موقع برينسا متخصص في تصميم وإنتاج الخرسانة الجاهزة، حيث نقدم حلولاً متكاملة لتلبية احتياجات مشاريع البناء. نركز على توفير منتجات خرسانية عالية الجودة، مصممة وفقًا لأحدث المعايير والمتطلبات، لضمان تحقيق أفضل النتائج في مشاريعك الإنشائية.'),
(89, 'ICIT', 'ICIT provides innovative software solutions tailored to meet your unique business needs. We focus on delivering customized programs that equip you with the tools necessary to enhance efficiency and streamline processes, contributing to achieving your goals in innovative and effective ways.', 'ICIT', 'موقع الابداع المتكامل لتقنيه المعلومات يقدم الحلول البرمجية المبتكرة المصممة خصيصًا لتلبية احتياجات عملك الفريدة. نحن نركز على تقديم برامج مخصصة توفر لك الأدوات اللازمة لتحسين الكفاءة وتسهيل العمليات، مما يساهم في تحقيق أهدافك بطرق مبتكرة وفعالة.'),
(90, 'Kafa\'at Al-Omran', 'Kafa\'at Al-Omran provides creativity and engineering to create a legacy for future generations. We focus on delivering innovative and meticulously designed solutions aimed at achieving sustainable impact and making a positive change that extends across generations.', 'كفاءه العمران', 'موقع كفاءه العمران يقدم الإبداع والهندسة لخلق بصمة تُبنى للأجيال القادمة. نحن نركز على تقديم حلول مبتكرة ومصممة بعناية، تهدف إلى تحقيق تأثير مستدام وإحداث تغيير إيجابي يمتد عبر الأجيال.'),
(91, 'Mishwar', 'Mishwar is an introductory site for the Mishwar app, which offers delivery services that make travel easier and more comfortable. Join us today and enjoy fixed routes and exceptional service, ensuring a smooth and pleasant travel experience.', 'مشوار', 'هوية بصرية لتطبيق مشوار الذي يعمل في مجال نقل الركاب'),
(92, 'JAY', 'JAY is an introductory site for an app that includes both a driver app and a client app. For drivers, the app provides the opportunity to deliver clients and earn additional income. For clients, the app allows them to request delivery services at any time and from any location, offering convenience and flexibility in accessing the service they need.', 'جاي', 'موقع جاي هو موقع تعريفي لتطبيق يتضمن تطبيقًا للسائق وآخر للعميل. بالنسبة للسائق، يتيح التطبيق فرصة توصيل العملاء وكسب المزيد من المال. أما بالنسبة للعميل، فيمكنه طلب خدمة التوصيل في أي وقت ومن أي مكان، مما يوفر له الراحة والمرونة في الحصول على الخدمة التي يحتاجها.'),
(93, 'Amalaki', 'Amalaki is a platform that helps you manage your real estate activity from anywhere. Get an integrated property management and real estate marketing system that supports VAT and mobile applications, simplifying property management and maximizing the effectiveness of your marketing efforts.', 'املاكي', 'موقع املاكي هو منصة تساعدك على إدارة نشاطك العقاري من أي مكان. احصل على نظام إدارة الأملاك العقارية والتسويق العقاري المتكامل، والذي يدعم ضريبة القيمة المضافة وتطبيقات الجوال، لتبسيط إدارة الممتلكات وتحقيق أقصى استفادة من جهودك التسويقية.'),
(94, 'Circle', 'Circle is an introductory site for an app that offers a diverse range of products for personal care, groceries, baby products, home essentials, and much more. Discover a comprehensive shopping experience that includes everything you need in one place, with easy access to all your daily necessities.', 'Circle', 'عالم كامل من التسوّق على بُعد نقرة نحن تطبيق للتسوق فريد من نوعه، نوفر لك جميع المواد الغذائية والسلع الإستهلاكية، حيث نتيح لك طلب احتياجات منزلك من خضروات وفاكهة، منتجات البقالة، ألبان وجبن، لحوم ودواجن طازجة، المجمدات بأنواعها، التسالي، المخبوزات والحلويات، المنظفات، منتجات العناية بالأطفال، منتجات العناية الشخصية، أطعمة الحيوانات الأليفة، كل هذا وأكثر في مكان واحد بالقرب منك فقط على بُعد نقرة حمل التطبيق واستمتع بتجربة توصيل سريعة لاحتياجاتك تصلك أينما كُنت.'),
(95, 'My Gift', 'My Gift is an introductory site for an app that offers the perfect gifts for every occasion through our easy-to-use application. Whether it\'s birthdays, anniversaries, or special celebrations, our platform provides a wide selection of thoughtfully curated gifts to suit any event.', 'My Gift', 'موقع My Gift هو موقع تعريفي لتطبيق يقدم الهدايا المثالية لكل مناسبة من خلال تطبيقنا السهل الاستخدام. سواء كانت أعياد ميلاد، ذكرى سنوية، أو احتفالات خاصة، يوفر لك التطبيق مجموعة متنوعة من الهدايا المختارة بعناية لتناسب أي حدث.'),
(96, 'Home Masterplane', 'Home Masterplane is an introductory website for an app designed to protect your home, investment, and peace of mind. The app offers innovative solutions in roofing and waterproofing, giving you easy access to the best options that ensure long-lasting protection and the safety of your property.', 'Home Masterplane', 'موقع Home Masterplane هو موقع تعريفي بتطبيق مخصص لحماية منزلك واستثمارك وراحة بالك. يقدم لك التطبيق حلولًا مبتكرة في مجال التسقيف والعزل المائي، مما يتيح لك اكتشاف أفضل الخيارات التي تضمن حماية طويلة الأمد وسلامة منشآتك بسهولة وفي متناول يدك.'),
(97, 'Lend Me', 'Lend Me is a website where you can book your parking spot with ease and confidence. With Lend Me, you can secure an available space for your car effortlessly, while we handle the rest. Enjoy a hassle-free parking and retrieval experience with exceptional safety and comfort.', 'Lend Me', 'موقع Lend Me يتيح لك حجز مكانك في الجراج بكل سهولة وثقة. من خلاله، يمكنك تأمين مكان فارغ لسيارتك بسرعة وبساطة، بينما نتولى العناية بباقي التفاصيل. استمتع بتجربة ركن واسترجاع سيارتك دون أي عناء، مع ضمان أعلى مستويات الأمان والراحة.'),
(98, 'Gymat', 'Gymat is an informational website for a comprehensive fitness app designed to connect you with the best gyms, health clubs, and wellness resorts in your area, offering you a complete fitness experience.', 'Gymat', 'Gymat هو موقع تعريفي بتطبيق لياقة بدنية متكامل مصمم لربطك بأفضل الصالات الرياضية، النوادي الصحية، والمنتجعات الصحية في منطقتك، مما يوفر لك تجربة لياقة بدنية شاملة.'),
(99, 'One Sale', 'One Sale is an introductory website for a dedicated electronics shopping app. It allows you to explore a wide variety of the latest electronic devices and accessories, offering high quality and competitive prices. With a user-friendly design and a comfortable shopping experience, the app ensures you can easily and securely get the products you need, with fast shipping options and excellent customer support.', 'One Sale', 'موقع One Sale هو موقع تعريفي لتطبيق مخصص للتسوق المثالي للإلكترونيات. يتيح لك استكشاف مجموعة متنوعة من أحدث الأجهزة الإلكترونية والملحقات بجودة عالية وأسعار تنافسية. مع تصميم سهل الاستخدام وتجربة تسوق مريحة، يضمن لك التطبيق الحصول على المنتجات التي تحتاجها بسهولة وأمان، مع خيارات شحن سريعة ودعم عملاء متميز.');
INSERT INTO `projects` (`id`, `title-en`, `description-en`, `title-ar`, `description-ar`) VALUES
(100, 'SOLO Q', 'A complete visual identity for the SOLO Q application, a social networking application operating in Saudi Arabia, through which users share various events and occasions.', 'SOLO Q', 'هوية بصرية كاملة لتطبيق SOLO Q وهو تطبيق تواصل اجتماعي يعمل في السعودية يقوم بيه المستخدمون بمشاركة الايفينتات والامناسبات المختلفة'),
(101, 'Tarafo', 'Logo for a law firm \"Tarafo’ Law and Legal Consultations.', 'ترافع', 'لوجو لمكتب ترافع للمحاماه والاسشارات القانونية'),
(102, 'Al Raya Al Naqi', 'Visual identity for Al Raya Al Naqi Company, a mineral water company', 'الريع النقي', 'هوية بصرية لشركة الريع النقي وهي شركة مياة معدنية'),
(103, 'Husun', 'Logo of Husun ​​Real Estate and Contracting Company', 'حصون', 'لوجو شركة حصون للعقارات والمقاولات'),
(104, 'Sahl Sand', 'Sahl Sand Recruitment Company Logo', 'سهل ساند', 'لوجو شركة سهل ساند للاستقدام'),
(105, 'munasaba', 'Logo for the \"munasaba\" application for booking parties and events', 'مناسبة', 'لوجو لتطبيق \"مناسبة\" لحجز الحفلات والمناسبات'),
(106, 'Jobs in saudi', 'An application that aims to communicate between people looking for work and business owners looking for workers in various jobs.', 'وظائف السعودية', 'تطبيق يهدف الي التواصل بين الاشخاص الذين يبحثون عن عمل وبين اصحاب الشركات والذين يبحثون عن عمال في وظائف مختلفه'),
(107, 'Nuaris', 'A complete platform for managing yacht and boat reservations. It is a website and a control panel for the owner, user and agent.', 'نوارس', 'منصه كامله لادارة حجوزات اليخوت والمراكب وهو عبارة عن موقع الكتروني ولوحة تحكم للمالك والمستخدم والوكيل'),
(108, 'Home Fix', 'هو تطبيق يهدف إلى تسهيل عملية طلب خدمات الصيانة المنزلية بطريقة رقمية بسيطة وسريعة، من خلال واجهة استخدام واضحة وتجربة مستخدم مريحة.', 'Home Fix', 'هو تطبيق يهدف إلى تسهيل عملية طلب خدمات الصيانة المنزلية بطريقة رقمية بسيطة وسريعة، من خلال واجهة استخدام واضحة وتجربة مستخدم مريحة.'),
(109, 'Shanab', 'Shanab is an introductory site for an app that helps you find the nearest barbershops. Through the app, you can explore barbershops in your area, check business hours, and book an appointment with ease.', 'شنب', 'موقع شنب هو موقع تعريفي لتطبيق يساعدك في العثور على صالونات الحلاقة الأقرب إليك. من خلال التطبيق، يمكنك استكشاف صالونات الحلاقة في منطقتك، معرفة مواعيد العمل، وحجز موعد بكل سهولة.'),
(110, 'Tahi', 'Tahi is an introductory site for an app that helps you find all the nearby restaurants. Whether you\'re looking for a quick meal or a fancy dinner, the app provides a list of available restaurants with options for direct booking and delivery.', 'طاهي', 'طاهي هو موقع تعريفي لتطبيق يمكنك من إيجاد جميع المطاعم المحيطة بك. سواء كنت تبحث عن مطعم لتناول وجبة سريعة أو عشاء فاخر، يوفر التطبيق قائمة بالمطاعم المتاحة مع خيارات الحجز المباشر والتوصيل.'),
(111, 'Matrash', 'Matrash is an introductory site for an app dedicated to ordering food and delivering it to your doorstep. The app allows you to browse a variety of menus from the best restaurants in your city, with fast and secure delivery service.', 'متراش', 'موقع متراش هو موقع تعريفي لتطبيق مخصص لطلب الطعام وتوصيله إلى باب منزلك. يتيح لك التطبيق استعراض قوائم الطعام المتنوعة من أفضل المطاعم في مدينتك، مع خدمة توصيل سريعة وآمنة.'),
(112, 'Shipment', 'Shipment is an introductory site for another app offering food ordering and delivery directly to your home. Choose from a wide range of restaurants and dishes, and order what you crave for a quick and convenient delivery experience.', 'Shipment', 'موقع Shipment هو موقع تعريفي لتطبيق آخر يقدم خدمة طلب الطعام وتوصيله مباشرة إلى منزلك. اختر من بين مجموعة متنوعة من المطاعم والأطباق، واطلب ما تشتهيه ليصلك بسرعة وبكل راحة.'),
(113, 'Alammah', 'Alammah is an informative website offering services and products specifically tailored to meet the needs of major institutions and private and government sectors. We are committed to providing comprehensive and efficient solutions that support operational processes and help our clients achieve their goals with high quality and reliability, making us a trusted partner in fulfilling various organizational requirements.', 'العامة', 'موقع العامة هو موقع تعريفي يقدم الخدمات والمنتجات المصممة خصيصًا لتلبية احتياجات أكبر المؤسسات والقطاعات الخاصة والحكومية. نحرص على توفير حلول متكاملة وفعّالة تساهم في دعم العمليات التشغيلية وتحقيق أهداف العملاء بكفاءة وجودة عالية، مما يجعلنا شريكًا موثوقًا في تلبية مختلف الاحتياجات المؤسسية.'),
(114, 'Arab space', 'Arab space is an informational website dedicated to providing comprehensive digital services for projects. We offer innovative solutions, including website and app design and development, digital marketing management, and data analysis, all aimed at boosting project growth and ensuring success in the digital market. Our services are tailored to meet the unique needs of each project, ensuring goals are achieved efficiently.', 'عرب الفضاء', 'موقع عرب الفضاء هو موقع تعريفي مخصص لتقديم الخدمات الرقمية المتكاملة للمشاريع. نقدم حلولًا مبتكرة تشمل تصميم وتطوير المواقع والتطبيقات، إدارة التسويق الرقمي، وتحليل البيانات، وذلك بهدف تعزيز نمو المشاريع وتحقيق نجاحها في السوق الرقمي. نعمل على تقديم خدمات مصممة خصيصًا لتلبية احتياجات كل مشروع وضمان تحقيق أهدافه بكفاءة.'),
(115, 'Beauti', 'Visual identity design for a beauty center', 'بيوتي', 'تصميم هويه بصرية لمركز تجميل'),
(116, 'Exzt', 'Complete visual identity for Exzt, a company that works in the field of car maintenance and spare parts.', 'Exzt', 'هوية بصرية كاملة لشركة Exzt التي تعمل بمجال صيانات وقطع غيار السيارات'),
(117, 'Mishwar', 'Visual identity for the Mishwar app, which works in the field of passenger transportation', 'مشوار', 'هوية بصرية لتطبيق مشوار الذي يعمل في مجال نقل الركاب'),
(118, 'Kreaz', 'Kreaz website is an introductory platform for an app that offers your digital garden of fresh vegetables directly from our local fields. Through the app, you can explore a variety of seasonal vegetables and order with ease, ensuring fresh and healthy produce delivered right to your doorstep, with fast and high-quality delivery service.', 'كريز', 'موقع كريز هو موقع تعريفي لتطبيق يقدّم لك حديقتك الرقمية للخضروات الطازجة مباشرةً من حقولنا المحلية. من خلال التطبيق، يمكنك استكشاف مجموعة متنوعة من الخضروات الموسمية والطلب بسهولة، مما يضمن لك منتجات طازجة وصحية تصل إلى باب منزلك، مع خدمة توصيل سريعة وعالية الجودة.'),
(119, 'Investor', 'Investor is an introductory website for an app that allows you to communicate directly with project founders through our platform. You can ask questions and get additional clarifications before making an investment decision. We aim to facilitate communication between investors and entrepreneurs, helping you make informed investment decisions based on a clear understanding of the projects.', 'انفستور', 'موقع Investor هو موقع تعريفي لتطبيق يتيح لك التواصل مباشرة مع مؤسسي المشاريع عبر منصتنا. من خلال التطبيق، يمكنك طرح الأسئلة والحصول على توضيحات إضافية قبل اتخاذ قرار الاستثمار. نحن نهدف إلى تسهيل عملية التواصل بين المستثمرين ورواد الأعمال، مما يساعدك على اتخاذ قرارات استثمارية مدروسة ومبنية على فهم واضح للمشاريع.'),
(120, 'Order China', 'Order China is an informational website for an app that offers comfortable and healthy mattresses to enhance the quality of our customers\' sleep and provide a restful sleeping experience. Additionally, we provide high-quality and diverse home furniture, helping to perfectly furnish our customers\' homes with complete comfort.', 'Order china', 'موقع Order china هو موقع تعريفي لتطبيق يقدم مراتب مريحة وصحية لتحسين جودة نوم عملائنا وتوفير تجربة نوم مريحة. بالإضافة إلى ذلك، نوفر أثاثًا منزليًا عالي الجودة ومتنوعًا، مما يساعد في تجهيز منازل عملائنا بشكل مثالي وراحة تامة.'),
(121, 'Infinity', 'Infinity is an informational site for an app that offers next-generation medical services designed specifically to meet your unique needs. The app aims to enhance your well-being and that of your employees by providing advanced health solutions to ensure you achieve an optimal state of health and wellness.', 'Infinity', 'موقع Infinity هو موقع تعريفي لتطبيق يقدم خدمات طبية من الجيل القادم، مصممة خصيصًا لتلبية احتياجاتك المحددة. يهدف التطبيق إلى تعزيز رفاهيتك ورفاهية موظفيك من خلال تقديم حلول صحية متقدمة تضمن لك الوصول إلى حالة مثالية من الصحة والعافية.'),
(122, 'Aalam Al-Istiqdam', 'Aalam Al-Istiqdam is an informative website that brings together recruitment offices within the Kingdom of Saudi Arabia. The site aims to facilitate the process of searching for and contacting various recruitment offices, providing you with diverse options and distinguished services to meet your recruitment needs. Through the site, you can access top offices and compare offers and services easily to ensure you obtain the best solutions.', 'عالم الاستقدام', 'موقع عالم الاستقدام هو موقع تعريفي يجمع مكاتب الاستقدام داخل المملكة العربية السعودية. يهدف الموقع إلى تسهيل عملية البحث والاتصال بمكاتب الاستقدام المختلفة، مما يوفر لك خيارات متنوعة وخدمات متميزة لتلبية احتياجاتك في الاستقدام. من خلال الموقع، يمكنك الوصول إلى أفضل المكاتب ومقارنة العروض والخدمات بسهولة لضمان الحصول على الحلول المثلى.'),
(123, 'Sawn', 'Sawn is an informational site for an app that allows you to track the expiration dates of your products and provides regular alerts to ensure you use them in a timely manner. The app aims to help you efficiently monitor product expiration dates, contributing to your health and preventing waste.', 'صون', 'موقع صون هو موقع تعريفي لتطبيق يتيح لك متابعة مواعيد انتهاء صلاحية المنتجات الخاصة بك بفعالية. يقدم التطبيق تنبيهات دورية لضمان استخدامك للمنتجات في الوقت المناسب، مما يساعدك في الحفاظ على صحتك وتفادي إهدار المواد. يهدف التطبيق إلى تحسين إدارة المنتجات لديك بشكل ذكي ومنظم.'),
(124, 'Athath', 'Athath is an informational website for an app that offers comfortable and healthy mattresses to enhance the quality of our customers\' sleep and provide a restful sleeping experience. Additionally, we provide high-quality and diverse home furniture, helping to perfectly furnish our customers\' homes with complete comfort.', 'اثاث', 'موقع اثاث هو موقع تعريفي لتطبيق يقدم مراتب مريحة وصحية لتحسين جودة نوم عملائنا وتوفير تجربة نوم مريحة. بالإضافة إلى ذلك، نوفر أثاثًا منزليًا عالي الجودة ومتنوعًا، مما يساعد في تجهيز منازل عملائنا بشكل مثالي وراحة تامة.'),
(125, 'Zal', 'Zal is an introductory site for an app dedicated to booking various events. Through the app, you can easily find the perfect halls and venues for weddings, conferences, social events, and more, with the ability to customize options to suit your needs and preferences.', 'زل', 'موقع زل: هو موقع تعريفي لتطبيق مخصص لحجز المناسبات المختلفة. من خلال التطبيق، يمكنك بسهولة العثور على القاعات والأماكن المثالية لإقامة حفلات الزفاف، المؤتمرات، المناسبات الاجتماعية وغيرها، مع إمكانية تخصيص الخيارات بما يناسب احتياجاتك وتفضيلاتك.'),
(126, 'Cam Eyes', 'Cam Eyes is an introductory site for an app that offers a wide range of maintenance services for cameras and networks. Whether you need surveillance camera repairs or home and office network maintenance, the app provides quick and efficient solutions with reliable support service.', 'Cam Eyes', 'موقع Cam Eyes هو موقع تعريفي لتطبيق يقدم خدمات الصيانة المتنوعة للكاميرات والشبكات. سواء كنت بحاجة إلى إصلاح كاميرات المراقبة أو صيانة الشبكات المنزلية أو المكتبية، يقدم التطبيق حلولًا سريعة وفعالة مع خدمة دعم موثوقة.'),
(127, 'Almajed', 'موقع الكترونى لشركة الماجد للاستقدام بمدينة جدة أحد اعرق مكاتب الاستقدام على مستوى المملكة.', 'الماجد للاستقدام', 'موقع الكترونى لشركة الماجد للاستقدام بمدينة جدة أحد اعرق مكاتب الاستقدام على مستوى المملكة.'),
(128, 'Muhyt', 'موقع الكترونى لمكتب المحيط لخدمات استقدام العمالة المنزلية والذى يعتبر أفضل مكتب استقدام عمالة منزلية حاصل على ترخيص من وزارة الموارد البشرية ومعتمد في مساند لتوفير خدمات استقدام عمالة منزلية بمعايير الجودة العالمية.', 'المحيط للاستقدام', 'موقع الكترونى لمكتب المحيط لخدمات استقدام العمالة المنزلية والذى يعتبر أفضل مكتب استقدام عمالة منزلية حاصل على ترخيص من وزارة الموارد البشرية ومعتمد في مساند لتوفير خدمات استقدام عمالة منزلية بمعايير الجودة العالمية.'),
(129, 'Platinum', 'موقع الكترونى لشركة بلاتنيوم الشرقية للاستقدام من اكبر مكاتب الاستقدام في المملكة العربية السعودية.', 'بلاتنيوم الشرقية للاستقدام', 'موقع الكترونى لشركة بلاتنيوم الشرقية للاستقدام من اكبر مكاتب الاستقدام في المملكة العربية السعودية.'),
(130, 'Mawtin', 'موقع الكترونى لشركة موطن أحد أعرق مكاتب الاستقدام في المملكة منذ أكثر من 30 سنة و 10 فروع خارج المملكة.', 'موطن للاستقدام', 'موقع الكترونى لشركة موطن أحد أعرق مكاتب الاستقدام في المملكة منذ أكثر من 30 سنة و 10 فروع خارج المملكة.'),
(131, 'Aljawhara', 'موقع الكترونى لأكبر مكتب استقدام فى المملكة العربية السعودية.', 'الجوهرة الأولى للاستقدام', 'موقع الكترونى لأكبر مكتب استقدام فى المملكة العربية السعودية.'),
(132, 'عبر الشرق للاستقدام', 'موقع الكترونى لمكتب عبر الشرق أفضل مكتب استقدام عمالة منزلية حاصل على ترخيص من منصة مساند الحكومية لتوفير خدمات استقدام عمالة منزلية بمعايير الجودة العالمية.', 'عبر الشرق للاستقدام', 'موقع الكترونى لمكتب عبر الشرق أفضل مكتب استقدام عمالة منزلية حاصل على ترخيص من منصة مساند الحكومية لتوفير خدمات استقدام عمالة منزلية بمعايير الجودة العالمية.'),
(133, 'Taraf', 'موقع الكترونى لمكتب ترف الأعمال للاستقدام فى المملكة العربية السعودية.', 'ترف الأعمال للاستقدام', 'موقع الكترونى لمكتب ترف الأعمال للاستقدام فى المملكة العربية السعودية.'),
(134, 'Rawafed', 'موقع الكترونى لمكتب روافد من اكبر مكاتب الاستقدام في المملكة العربية السعودية.', 'روافد نجد للاستقدام', 'موقع الكترونى لمكتب روافد من اكبر مكاتب الاستقدام في المملكة العربية السعودية.'),
(135, 'Somu', 'موقع الكترونى لشركة سمو للتدريب فى المملكة العربية السعودية.', 'سمو', 'موقع الكترونى لشركة سمو للتدريب فى المملكة العربية السعودية.'),
(136, 'Ebhar', 'موقع الكترونى لمنصة ابهار لنشر وتوزيع الكتب.', 'ابهار', 'موقع الكترونى لمنصة ابهار لنشر وتوزيع الكتب.'),
(137, 'Tameem Law', 'موقع الكترونى لشركة تميم الحسينــان للمحامـاة والاستشــارات القانونيـة فى المملكة العربية السعودية.', 'Tameem Law', 'موقع الكترونى لشركة تميم الحسينــان للمحامـاة والاستشــارات القانونيـة فى المملكة العربية السعودية.');

-- --------------------------------------------------------

--
-- Table structure for table `projects_category`
--

CREATE TABLE `projects_category` (
  `pid` int(11) NOT NULL,
  `cid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projects_category`
--

INSERT INTO `projects_category` (`pid`, `cid`) VALUES
(28, 3),
(20, 3),
(34, 3),
(2, 3),
(18, 3),
(64, 3),
(5, 3),
(48, 3),
(66, 3),
(67, 3),
(68, 3),
(29, 3),
(33, 3),
(108, 3),
(30, 3),
(6, 3),
(25, 3),
(58, 3),
(4, 3),
(69, 3),
(70, 3),
(31, 3),
(1, 3),
(26, 3),
(32, 3),
(36, 3),
(57, 3),
(8, 3),
(47, 3),
(23, 3),
(7, 3),
(27, 3),
(19, 3),
(65, 3),
(56, 3),
(55, 3),
(35, 3),
(72, 3),
(71, 3),
(59, 3),
(102, 1),
(115, 1),
(116, 1),
(103, 1),
(91, 1),
(100, 1),
(104, 1),
(101, 1),
(105, 1),
(21, 2),
(20, 2),
(2, 2),
(18, 2),
(5, 2),
(16, 2),
(48, 2),
(46, 2),
(6, 2),
(25, 2),
(4, 2),
(3, 2),
(1, 2),
(26, 2),
(107, 2),
(8, 2),
(47, 2),
(17, 2),
(7, 2),
(27, 2),
(19, 2),
(77, 4),
(82, 4),
(62, 4),
(122, 4),
(113, 4),
(78, 4),
(131, 4),
(127, 4),
(75, 4),
(93, 4),
(114, 4),
(84, 4),
(124, 4),
(45, 4),
(126, 4),
(86, 4),
(64, 4),
(11, 4),
(43, 4),
(44, 4),
(13, 4),
(5, 4),
(136, 4),
(51, 4),
(49, 4),
(9, 4),
(98, 4),
(79, 4),
(96, 4),
(89, 4),
(50, 4),
(119, 4),
(92, 4),
(25, 4),
(90, 4),
(73, 4),
(4, 4),
(97, 4),
(14, 4),
(53, 4),
(111, 4),
(130, 4),
(91, 4),
(128, 4),
(95, 4),
(63, 4),
(99, 4),
(120, 4),
(129, 4),
(88, 4),
(41, 4),
(54, 4),
(134, 4),
(38, 4),
(10, 4),
(80, 4),
(123, 4),
(109, 4),
(23, 4),
(61, 4),
(83, 4),
(85, 4),
(135, 4),
(39, 4),
(60, 4),
(110, 4),
(137, 4),
(133, 4),
(40, 4),
(81, 4),
(37, 4),
(22, 4),
(15, 4),
(125, 4),
(74, 4),
(52, 4),
(132, 4),
(121, 4),
(118, 4),
(117, 1),
(112, 4),
(106, 3),
(94, 3),
(87, 4),
(76, 4),
(42, 4),
(24, 4),
(12, 4);

-- --------------------------------------------------------

--
-- Table structure for table `projects_features`
--

CREATE TABLE `projects_features` (
  `id` int(11) NOT NULL,
  `feature-en` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `feature-ar` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projects_features`
--

INSERT INTO `projects_features` (`id`, `feature-en`, `feature-ar`) VALUES
(1, 'Efficiently Manage Care Schedules', 'إدارة جداول الرعاية بكفاءة'),
(1, 'Record Health Data for Each Livestock', 'سجيل بيانات صحية لكل حلال'),
(2, 'Integration to maintenance systems.', 'تكامل مع أنظمة الصيانة.'),
(2, 'Integration to financial systems.', 'تكامل مع الأنظمة المالية.'),
(2, 'Complete property record with engineering data.', 'سجل عقاري متكامل مع البيانات الهندسية.'),
(2, 'Easy communication with brokers.', 'تحديث حالة الوحدات ومتابعة التنفيذ.'),
(2, 'Enhances spatial decision making through analytics.', 'تعزيز اتخاذ القرارات المكانية من خلال التحليلات.'),
(2, 'Smart city and smart home capabilities.', 'قدرات المدن الذكية والمنازل الذكية.'),
(18, 'Support working offline', 'يدعم العمل بدون انترنت'),
(18, 'Sync invoices and clients', 'مزامنة الفواتير و العملاء'),
(18, 'Print invoice using sunmi and bluetooth', 'طباعة الفاتورة ب سانومي و بلوتوث'),
(19, 'Forming teams', 'تكوين فريق'),
(19, 'Online payments', 'دفع اونلاين'),
(19, 'Buying and selling sports products', 'بيع و شراء منتجات رياضية'),
(19, 'Following sports news', 'متابعة الاخبار الرياضية'),
(26, 'Manage all properties and real estate, and display expenses, revenues, and profits.', 'ادارة جميع الاملاك و العقارات و عرض المصروفات و الايرادات و الارباح'),
(27, 'Provides all types of auto parts in all varieties.', 'يوفر جميع انواع قطع غيار السيارات بجميع انواعها'),
(45, 'A modern and attractive design that makes navigation easy and provides a comfortable user experience.', 'واجهة واضحة ومنظمة تعرض المحتوى بشكل أنيق وبسيط.'),
(45, 'A clear and organized interface that presents content in a sleek and simple way.', 'تصميم عصري وجذاب يسهّل التصفح ويوفر تجربة مستخدم مريحة.'),
(84, 'Simple and professional design that facilitates navigation.', 'تصميم بسيط واحترافي يسهل التنقل بين الأقسام.'),
(84, 'Clear and detailed display of available labor with comprehensive information.', 'عرض واضح ومفصل للعمالة المتاحة مع معلومات شاملة.'),
(84, 'User interface supports quick browsing and time-saving.', 'واجهة مستخدم تدعم التصفح السريع وتوفير الوقت.'),
(85, 'Simple and easy-to-navigate design for a comfortable user experience.', 'تصميم بسيط وسهل التصفح يوفر تجربة مريحة للمستخدم.'),
(85, 'Well-organized product displays with clear images make shopping easier.', 'عرض المنتجات منظم مع صور واضحة تجعل التسوق أسهل.'),
(88, 'The site offers an easy-to-use experience and rich content in both Arabic and English.', 'يقدم الموقع تجربة سهلة ومحتوى غني باللغتين العربية والإنجليزية.'),
(88, 'It highlights services and projects with clarity and quality.', 'يعرض الخدمات والمشاريع بجودة ووضوح.'),
(88, 'It reflects the company\'s commitment to Vision 2030 and excellence in construction.', 'يجسد التزام الشركة برؤية 2030 وجودة البناء.'),
(120, 'Modern, responsive design for user comfort.', 'تصميم عصري ومتجاوب لراحة المستخدم.'),
(120, 'Clear product displays with detailed specs.', 'عرض منتجات واضح مع تفاصيل دقيقة.'),
(120, 'Advanced filtering options for easy search.', 'خيارات تصفية متقدمة لتسهيل البحث.'),
(113, 'The website design reflects the company’s professionalism in providing advanced communication solutions.', 'تصميم الموقع يعكس احترافية الشركة في تقديم حلول الاتصال المتطورة.'),
(113, 'A simple interface that makes it easy for visitors to access product and service information.', 'واجهة بسيطة تسهّل على الزوار الوصول إلى معلومات المنتجات والخدمات بسهولة.'),
(114, 'Innovative design that offers an easy and effective browsing experience.', 'تصميم مبتكر يتيح تجربة تصفح سهلة وفعالة.'),
(114, 'Focuses on providing tailored software solutions for business needs.', 'يركز على تقديم حلول برمجية مخصصة لاحتياجات الأعمال.');

-- --------------------------------------------------------

--
-- Table structure for table `projects_programming_languages`
--

CREATE TABLE `projects_programming_languages` (
  `pid` int(11) NOT NULL,
  `plid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projects_programming_languages`
--

INSERT INTO `projects_programming_languages` (`pid`, `plid`) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(3, 1),
(3, 2),
(3, 3),
(4, 2),
(5, 2),
(6, 1),
(6, 2),
(6, 4),
(6, 5),
(7, 1),
(7, 2),
(7, 3),
(8, 1),
(8, 2),
(8, 3),
(9, 2),
(10, 2),
(11, 2),
(13, 2),
(14, 2),
(15, 2),
(16, 1),
(16, 2),
(16, 4),
(16, 5),
(17, 1),
(17, 2),
(17, 3),
(18, 1),
(18, 2),
(18, 4),
(19, 1),
(19, 2),
(19, 3),
(20, 1),
(20, 2),
(20, 4),
(21, 1),
(21, 2),
(21, 3),
(22, 2),
(23, 2),
(25, 2),
(26, 1),
(26, 2),
(26, 3),
(27, 1),
(27, 2),
(27, 3),
(46, 6),
(47, 1),
(47, 2),
(47, 3),
(48, 1),
(48, 2),
(48, 3),
(49, 2),
(50, 2),
(51, 2),
(52, 2),
(53, 2),
(54, 2),
(37, 2),
(38, 2),
(39, 2),
(40, 2),
(41, 2),
(43, 2),
(44, 2),
(45, 2),
(45, 1),
(45, 7),
(82, 2),
(82, 1),
(82, 8),
(83, 2),
(84, 2),
(85, 2),
(86, 2),
(88, 2),
(88, 1),
(88, 7),
(88, 9),
(89, 2),
(90, 2),
(73, 2),
(74, 2),
(75, 2),
(77, 2),
(78, 2),
(79, 2),
(80, 2),
(81, 2),
(91, 10),
(91, 11),
(92, 2),
(93, 2),
(64, 1),
(64, 2),
(64, 3),
(95, 2),
(97, 2),
(98, 2),
(99, 2),
(119, 2),
(120, 2),
(122, 2),
(123, 2),
(124, 2),
(125, 2),
(126, 2),
(109, 2),
(110, 2),
(111, 2),
(113, 2),
(114, 2),
(114, 1),
(114, 9),
(115, 10),
(115, 11),
(116, 10),
(116, 11),
(100, 10),
(100, 11),
(101, 10),
(101, 11),
(102, 10),
(102, 11),
(103, 10),
(103, 11),
(104, 10),
(104, 11),
(105, 10),
(105, 11),
(106, 6),
(107, 6),
(108, 1),
(108, 2),
(108, 3),
(28, 1),
(28, 2),
(28, 3),
(29, 1),
(29, 2),
(29, 3),
(30, 1),
(30, 2),
(30, 3),
(36, 1),
(36, 2),
(36, 3),
(65, 1),
(65, 2),
(65, 3),
(66, 1),
(66, 2),
(66, 3),
(67, 1),
(67, 2),
(67, 3),
(68, 1),
(68, 2),
(68, 3),
(69, 1),
(69, 2),
(69, 3),
(70, 1),
(70, 2),
(70, 3),
(71, 1),
(71, 2),
(71, 3),
(72, 1),
(72, 2),
(72, 3),
(55, 1),
(55, 2),
(55, 3),
(56, 1),
(56, 2),
(56, 3),
(57, 1),
(57, 2),
(57, 3),
(58, 1),
(58, 2),
(58, 3),
(59, 1),
(59, 2),
(59, 3),
(60, 1),
(60, 2),
(61, 1),
(61, 2),
(62, 1),
(62, 2),
(63, 1),
(63, 2),
(127, 1),
(127, 2),
(128, 1),
(128, 2),
(129, 1),
(129, 2),
(130, 1),
(130, 2),
(131, 1),
(131, 2),
(132, 1),
(132, 2),
(133, 1),
(133, 2),
(134, 1),
(134, 2),
(135, 1),
(135, 2),
(136, 1),
(136, 2),
(137, 1),
(137, 2),
(121, 9),
(121, 7),
(121, 8),
(121, 2),
(121, 1);

-- --------------------------------------------------------

--
-- Table structure for table `projects_service_badge`
--

CREATE TABLE `projects_service_badge` (
  `pid` int(11) NOT NULL,
  `sbid` int(11) NOT NULL,
  `link` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projects_service_badge`
--

INSERT INTO `projects_service_badge` (`pid`, `sbid`, `link`) VALUES
(1, 3, 'https://www.figma.com/proto/Hy9SQi3cHxlhYGeprddMYZ/%D9%85%D9%82%D8%A7%D9%86%D9%8A?page-id=0%3A1&node-id=2201-3443&starting-point-node-id=3%3A2040&t=DP8vnO2ng8KwFpjG-1'),
(1, 2, 'https://mqane.com/'),
(1, 4, 'https://apps.apple.com/us/app/%D9%85%D9%82%D8%A7%D9%86%D9%8A-mqane/id6477574946'),
(1, 1, 'https://play.google.com/store/apps/details?id=com.nami.maqane'),
(2, 3, 'https://www.figma.com/proto/SxMXDamCXHm6FhH0jFs7OX/Aqarverse?node-id=0-1&viewport=352%2C105%2C0.02&t=twx0F74cRPP2QY8b-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A51'),
(2, 2, 'https://www.aqarverse.com/'),
(2, 1, 'https://play.google.com/store/apps/details?id=com.app.aqaarverse'),
(2, 4, 'https://apps.apple.com/us/app/aqar-verse/id6503445241'),
(3, 3, 'https://www.figma.com/proto/9WTn2sc1Y0ukn1drn24Zct/%D8%AD%D8%A7%D8%B6%D8%B1%D9%8A%D9%86?node-id=0-1&t=89aKHgd2DG5FyqA4-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A101'),
(3, 4, 'https://apps.apple.com/us/app/hadreen-%D8%AD%D8%A7%D8%B6%D8%B1%D9%8A%D9%86/id6470710514'),
(4, 2, 'https://nami-design-new.github.io/Kreaz/'),
(5, 2, 'https://designforge-ui.com/Ditch-it/index.html'),
(6, 2, 'https://jobsinsaudi.me/'),
(6, 1, 'https://play.google.com/store/apps/details?id=com.app.jobsinsaudi'),
(6, 4, 'https://apps.apple.com/eg/app/jobs-in-saudi/id6504855590'),
(6, 3, 'https://www.figma.com/proto/fKNel12Mef0RGp5UTblsPY/Jobs-in-saudi?node-id=0-1&viewport=-1414%2C601%2C0.38&t=7wqDpWJGrIRlaZ0i-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A19'),
(7, 4, 'https://apps.apple.com/us/app/solo-q/id6446649279'),
(7, 3, 'https://www.figma.com/proto/yQlXLm2dXSsJc0Oc8Znbdx/Solo-Q?node-id=0-1&viewport=280%2C269%2C0.06&t=13TSj13lBhbAUGGu-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=68%3A650'),
(8, 3, 'https://www.figma.com/proto/gd8uUrZ8z70mGLQYItKCOy/%D8%B1%D9%85%D8%A7%D8%AF%D8%A7?node-id=0-1&viewport=421%2C83%2C0.05&t=A576KDzSg1f5sh0T-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A478'),
(8, 1, 'https://play.google.com/store/apps/details?id=com.app.rmada'),
(8, 4, 'https://apps.apple.com/us/app/rmada/id6482992671'),
(9, 2, 'https://designforge-ui.com/Golf-Saudi/'),
(10, 2, 'https://designforge-ui.com/Romoz-charitable-landing/'),
(11, 2, 'https://designforge-ui.com/cool-car-v2/index.html'),
(13, 2, 'https://designforge-ui.com/Dieaya-Plus/index.html'),
(14, 2, 'https://mqane.com/'),
(15, 2, 'https://yengz.vercel.app/'),
(16, 4, 'https://apps.apple.com/us/app/%D8%AF%D9%88%D9%86%D8%A7%D8%AA-%D9%84%D8%A7%D9%86%D8%AF/id6449186941'),
(16, 3, 'https://www.figma.com/proto/PBnpIfeLxzEDDf9vf3b8gK/donut-land?node-id=11-1198&p=f&t=PFjjuPRw0Na6LInD-0&scaling=scale-down&content-scaling=fixed&page-id=4%3A2&starting-point-node-id=11%3A1154'),
(17, 3, 'https://www.figma.com/proto/nIDn5Q0MyUOQD2rQyAoZpv/sama?node-id=0-2149&p=f&t=D9oFBloVYuqTRSU3-0&scaling=scale-down&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=0%3A2149'),
(18, 3, 'https://www.figma.com/proto/QxNyFFpobDX3liodi6i5PW/cashier?node-id=1205-675&p=f&t=XHyLX32CRdOabP6t-0&scaling=scale-down&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=1205%3A664'),
(19, 3, 'https://www.figma.com/proto/Qcz7tvW0sSXFEAAdvMzL91/sportofy?node-id=0-1&p=f&viewport=740%2C235%2C0.06&t=hUQssBiPZemEQAHF-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=18%3A193'),
(20, 4, 'https://apps.apple.com/us/app/albayt-%D8%A7%D9%84%D8%A8%D9%8A%D8%AA/id6443836336'),
(20, 3, 'https://www.figma.com/proto/ttOznBVTFmjBBxrDRChpCT/Albayt?node-id=0-1&node-type=canvas&viewport=-1512%2C-1266%2C0.13&t=q1vS11lcZnmlrW6l-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=413%3A3'),
(21, 3, 'https://www.figma.com/proto/9O7zitSlvL9tltPzlebnJ8/alftoon?node-id=4-59&p=f&t=6181xD3lrDcStWzP-0&scaling=scale-down&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=4%3A142'),
(22, 2, 'https://designforge-ui.com/wkb/index.html'),
(23, 2, 'https://nami-design-new.github.io/shipment-landing/'),
(25, 2, 'https://nami-design-new.github.io/Kabbut-landingpage/'),
(26, 3, 'https://www.figma.com/proto/951Wtf4an1G11bJ7SyuijK/msahat-absher?node-id=901-824&p=f&t=g6xfk2wpXQ3UQoWI-0&scaling=scale-down&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=901%3A824'),
(26, 4, 'https://apps.apple.com/us/app/%D9%85%D8%B3%D8%A7%D8%AD%D8%A7%D8%AA-%D8%A3%D8%A8%D8%B4%D8%B1-%D8%A7%D9%84%D8%B9%D9%82%D8%A7%D8%B1%D9%8A/id1665470269'),
(26, 1, 'https://play.google.com/store/apps/details?id=com.msahat.absher'),
(27, 2, 'https://nami-design-new.github.io/SpareIn-landing/'),
(27, 3, 'https://www.figma.com/design/ULHP60BDuczOQ28aQYxqSk/Spare-IN?t=F2rJxYrLxIdooS9X-0'),
(46, 3, 'https://www.figma.com/proto/L7sIyKbqes5A4NJLDCFsKy/home-masterplan?node-id=300-7692&p=f&t=4bDG9wO0ySgDRby3-0&scaling=scale-down&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=300%3A2671'),
(47, 1, 'https://play.google.com/store/apps/details?id=com.application.sada'),
(47, 2, 'https://nami-design-new.github.io/landing-camEyes/'),
(47, 3, 'https://www.figma.com/proto/Qdonqshxe6UTefSnMDKSZd/cam-eyes?node-id=101-2586&p=f&t=aOeQiO7nhY9d3nZX-0&scaling=scale-down&content-scaling=fixed&page-id=101%3A2323&starting-point-node-id=101%3A4428'),
(48, 3, 'https://www.figma.com/proto/fpc2BJku4Ob9XTFpA0mniL/DR-Car?node-id=1-383&p=f&t=uDd4zVcE8AfYh2ZI-0&scaling=scale-down&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=1%3A1734'),
(48, 4, 'https://apps.apple.com/us/app/dr-car/id6476827837'),
(49, 2, 'https://designforge-ui.com/extend/index.html'),
(50, 2, 'https://nami-design-new.github.io/Infinity/'),
(51, 2, 'https://designforge-ui.com/Extend-Academy/'),
(52, 2, 'https://designforge-ui.com/zerooneZ/'),
(53, 2, 'https://designforge-ui.com/masader/'),
(54, 2, 'https://designforge-ui.com/Rwafed-business/'),
(37, 2, 'https://designforge-ui.com/Tmulty/'),
(38, 2, 'https://designforge-ui.com/ride-scanner-landingpage/'),
(39, 2, 'https://designforge-ui.com/SpareIn-landing/'),
(40, 2, 'https://designforge-ui.com/tatweer/index.html'),
(41, 2, 'https://designforge-ui.com/Tarafue/'),
(43, 2, 'https://nami-design-new.github.io/council-of-ngos/'),
(44, 2, 'https://nami-design-new.github.io/Datax/'),
(45, 2, 'https://designforge-ui.com/Balaconah'),
(82, 2, 'https://designforge-ui.com/3M'),
(83, 2, 'https://nami-design-new.github.io/new-landingPage/index.html'),
(84, 2, 'https://ussusalenjaz.sa/ar'),
(85, 2, 'https://designforge-ui.com/Siulah-store/'),
(86, 2, 'https://nami-design-new.github.io/Car-finder/'),
(88, 2, 'http://www.prainsa.com.sa/'),
(89, 2, 'https://nami-design-new.github.io/ICIT/'),
(90, 2, 'https://nami-design-new.github.io/Urban-efficiency/'),
(73, 2, 'https://nami-design-new.github.io/khedmaty/'),
(74, 2, 'https://nami-design-new.github.io/zelz/'),
(75, 2, 'https://designforge-ui.com/almutlak/'),
(77, 2, 'https://15smeals.com/ar'),
(78, 2, 'https://nami-design-new.github.io/Albarahmarket-landing/'),
(79, 2, 'https://nami-design-new.github.io/hadreen-landing-page/'),
(80, 2, 'https://nami-design-new.github.io/SalesMen-landingpage/'),
(81, 2, 'https://nami-design-new.github.io/TipNtouch-landingpage-/'),
(91, 5, 'https://nami-tec.com/en/portfolio/11#!'),
(92, 2, 'https://nami-design-new.github.io/JAY-Landingpage/'),
(93, 2, 'https://nami-design-new.github.io/Romoz-landing/'),
(64, 3, 'https://apps.apple.com/us/app/circle-mart/id6471109804'),
(64, 3, 'https://www.figma.com/proto/Qq9XRmWMKmXolqMyocgwIG/Circle?node-id=0-1&p=f&viewport=758%2C246%2C0.11&t=LAVkWzo7zby95kcV-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A211'),
(95, 2, 'https://nami-design-new.github.io/My-Gift/'),
(97, 2, 'https://nami-design-new.github.io/lendme-landingpage/'),
(98, 2, 'https://nami-design-new.github.io/Gymat/'),
(99, 2, 'https://nami-design-new.github.io/one-sale/'),
(119, 2, 'https://nami-design-new.github.io/investor/'),
(120, 2, 'https://designforge-ui.com/order-china/'),
(122, 2, 'https://nami-design-new.github.io/Recruitment-world/'),
(123, 2, 'https://nami-design-new.github.io/sawn/'),
(124, 2, 'https://nami-design-new.github.io/athath/'),
(125, 2, 'https://nami-design-new.github.io/landing-zal/'),
(126, 2, 'https://nami-design-new.github.io/landing-camEyes/'),
(109, 2, 'https://nami-design-new.github.io/Shanab/'),
(110, 2, 'https://nami-design-new.github.io/tahi-landing-page/'),
(111, 2, 'https://nami-design-new.github.io/matrash-landing/'),
(113, 2, 'https://designforge-ui.com/alammah'),
(114, 2, 'https://designforge-ui.com/arab-space/'),
(115, 5, 'https://nami-tec.com/en/portfolio/11#!'),
(116, 5, 'https://nami-tec.com/en/portfolio/11#!'),
(100, 5, 'https://nami-tec.com/en/portfolio/11#!'),
(101, 5, 'https://nami-tec.com/en/portfolio/11#!'),
(102, 5, 'https://nami-tec.com/en/portfolio/11#!'),
(103, 5, 'https://nami-tec.com/en/portfolio/11#!'),
(104, 5, 'https://nami-tec.com/en/portfolio/11#!'),
(105, 5, 'https://nami-tec.com/en/portfolio/11#!'),
(106, 3, 'https://www.figma.com/proto/fKNel12Mef0RGp5UTblsPY/Jobs-in-saudi?node-id=0-1&node-type=canvas&viewport=256%2C465%2C0.16&t=ABMaYWiCCgBY47P1-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A19'),
(107, 2, 'https://www.figma.com/proto/SrdDizCzOEldny3fxbxoxF/Nuaris?node-id=295-878&p=f&viewport=354%2C-22%2C0.02&t=5R3MCrpnsDTG488H-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=295%3A894'),
(107, 2, 'https://www.figma.com/proto/SrdDizCzOEldny3fxbxoxF/Nuaris?node-id=0-1&p=f&viewport=133%2C376%2C0.03&t=5R3MCrpnsDTG488H-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=3%3A18670'),
(108, 3, 'https://www.figma.com/proto/JZu6N31VZB71V4TKN3reoV/Home-Fix?node-id=0-1&p=f&viewport=-1172%2C246%2C0.74&t=nwP2v7u9kXAW3Tri-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A1925'),
(108, 1, 'https://play.google.com/store/apps/details?id=com.apps.homefix'),
(28, 3, 'https://www.figma.com/proto/gceRf6K0pFQNuJWUOhb02e/adhmn?node-id=0-1&p=f&viewport=565%2C290%2C0.1&t=D1yZfK8gHMj1wtre-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A196'),
(28, 1, 'https://play.google.com/store/apps/details?id=com.adhmn'),
(28, 4, 'https://apps.apple.com/eg/app/%D8%A7%D8%B6%D9%85%D9%86/id1346635159'),
(29, 2, 'https://alrajycompany.com/'),
(29, 4, 'https://apps.apple.com/eg/app/%D8%A7%D9%84%D8%B1%D8%A7%D8%AC%D9%8A/id6738651008'),
(29, 1, 'https://play.google.com/store/apps/details?id=com.apps.elragy&pcampaignid=web_share'),
(29, 3, 'https://www.figma.com/proto/JXw15Ctpj2LthMwFbVbluK/Elragy?node-id=0-1&p=f&viewport=493%2C280%2C0.06&t=MBmwwOVMNsG2dw8z-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=30%3A2853'),
(30, 3, 'https://www.figma.com/proto/0nMS3sZJV0Hxd3w7WmkZeT/Jay?node-id=0-1&p=f&viewport=1274%2C-1202%2C0.38&t=U31DtiHATKGlhfUy-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=103%3A8226'),
(30, 2, 'https://nami-design-new.github.io/JAY-Landingpage/'),
(36, 1, 'https://play.google.com/store/apps/details?id=com.app.pharma_tech'),
(36, 3, 'https://www.figma.com/proto/olJdZv3Wm95xOsaxjdcWu0/Pharma-tech?node-id=0-1&p=f&viewport=392%2C273%2C0.09&t=E08S439nycRHJ7AA-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A134'),
(65, 3, 'https://www.figma.com/proto/na4p7mwgqnOvU2mplAlKEa/StarReach?node-id=0-1&p=f&viewport=540%2C279%2C0.21&t=imK92ZhnKCdznvzX-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=3%3A14'),
(66, 3, 'https://www.figma.com/proto/O8RkAJKaGPEAd5OBfa0MHC/EXZT?node-id=0-1&p=f&viewport=441%2C369%2C0.04&t=isCByenJb9H52Sp5-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A1978'),
(67, 3, 'https://www.figma.com/proto/5tfQ9NiPfE28EYo1AOY4AN/Eagle-POS?node-id=0-1&p=f&viewport=663%2C381%2C0.11&t=veSe9IMNKR3cg04C-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A2'),
(68, 3, 'https://www.figma.com/proto/TyP69y31oi0C9L9FEbl2mM/El-filtar?node-id=0-1&p=f&viewport=662%2C210%2C0.1&t=tlZAJlQrqBDlHVtj-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=166%3A2957'),
(69, 3, 'https://www.figma.com/proto/SybGGWQhn1WNPGzgaNGpFR/liv?node-id=0-1&p=f&viewport=381%2C324%2C0.09&t=SZYS0T0CbgJmKDcl-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=1%3A210&show-proto-sidebar=1'),
(70, 3, 'https://www.figma.com/proto/re7DLx55ghy40yWFe01NFW/Maison-care?node-id=0-1&p=f&viewport=3377%2C544%2C0.62&t=GH2Feb41nBedsygB-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=4%3A141'),
(70, 1, 'https://play.google.com/store/apps/details?id=com.qutell.maison_care'),
(71, 3, 'https://www.figma.com/proto/CRx2DD2VW8bki8slP41uHE/Weekly?node-id=0-1&p=f&viewport=277%2C219%2C0.11&t=9FPBmmbdP1Fp3CIb-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=6%3A1816'),
(72, 3, 'https://www.figma.com/proto/TFE4idHRdUlYYUXW5J7OJO/Wateen?node-id=0-1&p=f&viewport=69%2C468%2C0.11&t=wCaqq5xcTT1EeuVd-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=921%3A1135'),
(55, 3, 'https://www.figma.com/proto/o9KYjwQUi49ulxiwd92FRy/%D8%A7%D8%B3%D8%B3-%D8%A7%D9%84%D8%A7%D9%86%D8%AC%D8%A7%D8%B2?node-id=0-1&p=f&viewport=425%2C478%2C0.09&t=Brm1nz0sR63JOOf4-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=2%3A1472'),
(55, 1, 'https://play.google.com/store/apps/details?id=com.nami.ososElEngaz'),
(56, 3, 'https://www.figma.com/proto/BaB32lOqw5TADjhhAqpnHj/%D8%B5%D9%8A%D8%A7%D9%86%D8%AA%D9%83%D9%88?node-id=0-1&p=f&viewport=6704%2C8442%2C0.09&t=nrORxCZcx1APQ5GR-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=27%3A3262'),
(56, 4, 'https://apps.apple.com/kw/app/%D8%B5%D9%8A%D8%A7%D9%86%D8%AA%D9%83%D9%88/id6503194220'),
(57, 3, 'https://www.figma.com/proto/EvcvaPSIKBeMLYKQJUGjr5/Ride-Scanner?node-id=0-1&p=f&viewport=365%2C57%2C0.04&t=NDWchmNao0Sdzilm-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=726%3A13976'),
(57, 1, 'https://play.google.com/store/apps/details?id=com.apps.ridescanner'),
(57, 4, 'https://apps.apple.com/us/app/ride-scanner/id6473918094'),
(58, 3, 'https://www.figma.com/proto/DTKttm3h8SIgOGsyi8GOhF/%D8%AE%D8%AF%D9%85%D8%AA%D9%8A?node-id=0-1&p=f&viewport=137%2C-65%2C0.08&t=4gmjF5tN25nCLqAl-0&scaling=scale-down&content-scaling=fixed&starting-point-node-id=3%3A158'),
(59, 3, 'https://www.figma.com/design/sFe5KlwIRvPtG7lGN3YIZk/%D8%B9%D8%B4%D9%8A%D8%B1?node-id=2002-79&t=Y6S82daplDwHMUzZ-1'),
(60, 2, 'https://designforge-ui.com/steel-beams/'),
(61, 2, 'https://designforge-ui.com/shroog/'),
(62, 2, 'https://designforge-ui.com/7aser/'),
(63, 2, 'https://designforge-ui.com/nawat-medical/'),
(127, 2, 'https://almajedrec.com/ar#'),
(128, 2, 'https://muhyt.com/ar'),
(129, 2, 'https://designforge-ui.com/platinum/'),
(130, 2, 'https://designforge-ui.com/mawtin/'),
(131, 2, 'https://designforge-ui.com/aljawhara/'),
(132, 2, 'https://designforge-ui.com/3abr-el4r2/'),
(133, 2, 'https://designforge-ui.com/taraf/'),
(134, 2, 'https://designforge-ui.com/rawafed/'),
(135, 2, 'https://somutraining.com/en'),
(136, 2, 'https://designforge-ui.com/ebhar/'),
(137, 2, 'https://designforge-ui.com/tamem/');

-- --------------------------------------------------------

--
-- Table structure for table `service-badge`
--

CREATE TABLE `service-badge` (
  `id` int(11) NOT NULL,
  `title-en` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `title-ar` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service-badge`
--

INSERT INTO `service-badge` (`id`, `title-en`, `title-ar`) VALUES
(1, 'Android application', 'تطبيق أندرويد'),
(2, 'website', 'الموقع الإلكتروني'),
(3, 'Application design', 'تصميم التطبيق'),
(4, 'iOS app', 'تطبيق iOS'),
(5, 'Graphic design', 'جرافيك دزاين');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `title-en` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `description-en` text CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `title-ar` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `description-ar` text CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `title-en`, `description-en`, `title-ar`, `description-ar`) VALUES
(1, 'Website development', 'We excel in building advanced and responsive websites that reflect your brand identity and help you communicate effectively with your audience. From design to implementation, we are committed to delivering an exceptional digital experience.', 'تطوير المواقع', 'نتميز في بناء مواقع ويب متطورة ومتجاوبة تعكس هوية عملك وتساعدك على التواصل بفعالية مع جمهورك. من التصميم إلى التنفيذ، نحرص على تقديم تجربة رقمية استثنائية.'),
(2, 'Mobile application development', 'We provide comprehensive solutions for developing mobile applications on both Android and iOS platforms, with a focus on performance and optimal user experience to ensure your apps achieve widespread success.', 'تطوير تطبيقات الهواتف', 'نقدم حلولًا متكاملة لتطوير تطبيقات الهواتف الذكية على نظامي التشغيل Android و iOS، مع التركيز على الأداء وتجربة المستخدم المثلى، لتحقق تطبيقاتك نجاحًا واسعًا.'),
(3, 'Digital marketing', 'We help you reach your target audience through advanced digital marketing strategies, including search engine optimization (SEO), social media marketing, and pay-per-click (PPC) advertising.', 'التسويق الرقمي', 'نساعدك على الوصول إلى جمهورك المستهدف من خلال استراتيجيات التسويق الرقمي المتقدمة، بما في ذلك تحسين محركات البحث (SEO)، التسويق عبر وسائل التواصل الاجتماعي، وإعلانات الدفع لكل نقرة (PPC).'),
(4, 'Technical consulting', 'We provide innovative cloud services that enable you to scale your business easily and securely. From cloud hosting to comprehensive cloud solutions, we are here to support your digital transformation.', 'الاستشارات التقنية', 'نقدم استشارات تقنية متخصصة لمساعدتك في اختيار وتطبيق أفضل الحلول التكنولوجية التي تلبي احتياجات عملك وتدفعه نحو النجاح الرقمي.'),
(5, 'Cloud services', 'We offer specialized technical consulting to help you choose and implement the best technological solutions that meet your business needs and drive digital success.', 'خدمات السحابة', 'نقدم خدمات سحابية مبتكرة تتيح لك توسيع نطاق عملك بسهولة وأمان. من الاستضافة السحابية إلى الحلول السحابية المتكاملة، نحن هنا لدعم تحولك الرقمي.'),
(6, 'Design services', 'We offer a comprehensive range of design services that include graphic design and brand identity design.We work to create innovative designs that reflect the essence of your brand and attract the attention of your audience.', 'خدمات التصميم', 'نقدم مجموعة شاملة من خدمات التصميم التي تشمل تصميم الجرافيك وتصميم هوية العلامة التجارية. نحن نعمل على خلق تصاميم مبتكرة تعكس جوهر علامتك التجارية وتجذب انتباه جمهورك.');

-- --------------------------------------------------------

--
-- Table structure for table `services_q&a`
--

CREATE TABLE `services_q&a` (
  `id` int(11) NOT NULL,
  `Q-en` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `A-en` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `Q-ar` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `A-ar` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services_q&a`
--

INSERT INTO `services_q&a` (`id`, `Q-en`, `A-en`, `Q-ar`, `A-ar`) VALUES
(1, 'What services does Nami provide?', 'Nami offers a variety of services including website design and development, application development, cybersecurity services, and data analysis, in addition to digital marketing solutions and software support and maintenance.', 'ما هي الخدمات التي تقدمها شركة نامي؟', 'تقدم شركة نامي مجموعة متنوعة من الخدمات تشمل تصميم وتطوير مواقع الويب، تطوير التطبيقات، خدمات الأمان السيبراني، وتحليل البيانات، بالإضافة إلى حلول التسويق الرقمي ودعم وصيانة البرمجيات.');

-- --------------------------------------------------------

--
-- Table structure for table `services_why-sec`
--

CREATE TABLE `services_why-sec` (
  `id` int(11) NOT NULL,
  `title-en` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `description-en` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `title-ar` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `description-ar` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services_why-sec`
--

INSERT INTO `services_why-sec` (`id`, `title-en`, `description-en`, `title-ar`, `description-ar`) VALUES
(1, 'Strong frame', 'At Nami, we excel at using the latest technologies and advanced frameworks to develop high-performance and flexible websites.', 'إطار قوي', 'نتميز في نامي باستخدام أحدث التقنيات والأطر المتقدمة لتطوير مواقع ويب عالية الأداء ومرنة.');

-- --------------------------------------------------------

--
-- Table structure for table `statistics`
--

CREATE TABLE `statistics` (
  `id` int(11) NOT NULL,
  `title-en` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `value` int(11) NOT NULL,
  `type` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `title-ar` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `statistics`
--

INSERT INTO `statistics` (`id`, `title-en`, `value`, `type`, `title-ar`) VALUES
(1, 'Years', 8, '+', 'سنوات'),
(2, 'Projects', 75, '+', 'مشاريع'),
(3, 'Mobile Application', 200, '+', 'تطبيقات موبايل'),
(4, 'Websites', 160, '+', 'مواقع ويب'),
(5, 'Customer satisfaction', 95, '%', 'رضا العملاء');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `marketing-agents`
--
ALTER TABLE `marketing-agents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `open-jobs`
--
ALTER TABLE `open-jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolio-category`
--
ALTER TABLE `portfolio-category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `programming-languages`
--
ALTER TABLE `programming-languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service-badge`
--
ALTER TABLE `service-badge`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services_q&a`
--
ALTER TABLE `services_q&a`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services_why-sec`
--
ALTER TABLE `services_why-sec`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `statistics`
--
ALTER TABLE `statistics`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `marketing-agents`
--
ALTER TABLE `marketing-agents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `open-jobs`
--
ALTER TABLE `open-jobs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `portfolio-category`
--
ALTER TABLE `portfolio-category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `programming-languages`
--
ALTER TABLE `programming-languages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=138;

--
-- AUTO_INCREMENT for table `service-badge`
--
ALTER TABLE `service-badge`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `services_q&a`
--
ALTER TABLE `services_q&a`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `services_why-sec`
--
ALTER TABLE `services_why-sec`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `statistics`
--
ALTER TABLE `statistics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
