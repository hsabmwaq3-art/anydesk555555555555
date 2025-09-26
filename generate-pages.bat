@echo off
echo Generating UAE Car Service Website Pages...

REM Create Fujairah page
echo Creating Fujairah page...
(
echo ^<!DOCTYPE html^>
echo ^<html lang="ar" dir="rtl"^>
echo ^<head^>
echo     ^<meta charset="UTF-8"^>
echo     ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
echo     ^<meta name="description" content="خدمات ونش الفجيرة - خدمة 24 ساعة لسحب السيارات المعطلة في الفجيرة - اتصل 0561309910"^>
echo     ^<meta name="keywords" content="ونش الفجيرة, سحب سيارات الفجيرة, خدمات طوارئ الفجيرة, ونش 24 ساعة الفجيرة"^>
echo     ^<title^>ونش الفجيرة ^| خدمة 24 ساعة ^| 0561309910^</title^>
echo     ^<link rel="stylesheet" href="styles.css"^>
echo     ^<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet"^>
echo ^</head^>
echo ^<body^>
echo     ^<header class="header"^>
echo         ^<div class="container"^>
echo             ^<h1^>ونش الفجيرة^</h1^>
echo             ^<a href="tel:0561309910" class="phone-btn"^>0561309910^</a^>
echo         ^</div^>
echo     ^</header^>
echo     ^<section class="hero"^>
echo         ^<h2^>ونش الفجيرة - خدمة 24 ساعة^</h2^>
echo         ^<p^>أسرع خدمة ونش في الفجيرة ودبا الفجيرة^</p^>
echo         ^<a href="tel:0561309910" class="btn-primary"^>اتصل الآن^</a^>
echo     ^</section^>
echo     ^<script src="script.js"^>^</script^>
echo ^</body^>
echo ^</html^>
) > fujairah.html

REM Create Umm Al Quwain page
echo Creating Umm Al Quwain page...
(
echo ^<!DOCTYPE html^>
echo ^<html lang="ar" dir="rtl"^>
echo ^<head^>
echo     ^<meta charset="UTF-8"^>
echo     ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
echo     ^<meta name="description" content="خدمات ونش أم القيوين - خدمة 24 ساعة لسحب السيارات المعطلة في أم القيوين - اتصل 0561309910"^>
echo     ^<meta name="keywords" content="ونش أم القيوين, سحب سيارات أم القيوين, خدمات طوارئ أم القيوين"^>
echo     ^<title^>ونش أم القيوين ^| خدمة 24 ساعة ^| 0561309910^</title^>
echo     ^<link rel="stylesheet" href="styles.css"^>
echo ^</head^>
echo ^<body^>
echo     ^<header class="header"^>
echo         ^<div class="container"^>
echo             ^<h1^>ونش أم القيوين^</h1^>
echo             ^<a href="tel:0561309910" class="phone-btn"^>0561309910^</a^>
echo         ^</div^>
echo     ^</header^>
echo     ^<section class="hero"^>
echo         ^<h2^>ونش أم القيوين - خدمة 24 ساعة^</h2^>
echo         ^<p^>أسرع خدمة ونش في أم القيوين^</p^>
echo         ^<a href="tel:0561309910" class="btn-primary"^>اتصل الآن^</a^>
echo     ^</section^>
echo     ^<script src="script.js"^>^</script^>
echo ^</body^>
echo ^</html^>
) > umm-al-quwain.html

echo All pages created successfully!
echo Total pages: 6 main pages + index.html
pause