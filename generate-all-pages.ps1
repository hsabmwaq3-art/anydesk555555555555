# UAE Car Service Website - Page Generator
# This script generates multiple pages for different UAE areas and services

$areas = @{
    "Dubai" = @(
        @{en="business-bay"; ar="بيزنس باي"},
        @{en="jlt"; ar="جميرا ليك تاورز"},
        @{en="barsha"; ar="برشا"},
        @{en="garhoud"; ar="الغرهود"},
        @{en="karama"; ar="كرامة"},
        @{en="satwa"; ar="ساتوا"},
        @{en="umm-suqeim"; ar="أم سقيم"},
        @{en="al-wasl"; ar="الوصل"},
        @{en="al-safa"; ar="الصفا"},
        @{en="al-mankhool"; ar="المنخول"},
        @{en="port-saeed"; ar="بور سعيد"},
        @{en="oud-metha"; ar="عود ميثاء"},
        @{en="zabeel"; ar="زعبيل"},
        @{en="al-qusais"; ar="القصيص"},
        @{en="mirdif"; ar="مردف"},
        @{en="rashidiya"; ar="الراشدية"},
        @{en="muhaisnah"; ar="المحيصنة"},
        @{en="twar"; ar="الطوار"},
        @{en="warsan"; ar="ورسان"},
        @{en="international-city"; ar="المدينة العالمية"},
        @{en="dragon-mart"; ar="دراغون مارت"},
        @{en="silicon-oasis"; ar="واحة السيليكون"},
        @{en="sports-city"; ar="مدينة دبي الرياضية"},
        @{en="motor-city"; ar="موتور سيتي"},
        @{en="green-community"; ar="المجتمع الأخضر"},
        @{en="studio-city"; ar="استوديو سيتي"},
        @{en="knowledge-village"; ar="قرية المعرفة"},
        @{en="academic-city"; ar="المدينة الأكاديمية"},
        @{en="healthcare-city"; ar="مدينة دبي الطبية"},
        @{en="festival-city"; ar="مدينة دبي فستيفال"},
        @{en="creek-harbour"; ar="خور دبي"}
    )
    "AbuDhabi" = @(
        @{en="masdar-city"; ar="مدينة مصدر"},
        @{en="al-reef"; ar="الريف"},
        @{en="mohammed-bin-zayed-city"; ar="مدينة محمد بن زايد"},
        @{en="al-shahama"; ar="الشهامة"},
        @{en="al-wathba"; ar="الوثبة"},
        @{en="mussafah"; ar="مصفح"},
        @{en="khalidiyah"; ar="الخالدية"},
        @{en="al-zahra"; ar="الزهراء"},
        @{en="al-bateen"; ar="الباطن"},
        @{en="al-karamah"; ar="الكرامة"},
        @{en="al-manhal"; ar="المنهل"},
        @{en="al-markaziyah"; ar="المركزية"},
        @{en="al-salam"; ar="السلام"},
        @{en="al-forsan"; ar="الفرسان"},
        @{en="shakhbout-city"; ar="مدينة شخبوط"},
        @{en="al-shamkha"; ar="الشمخة"},
        @{en="bloom-gardens"; ar="بلوم جاردنز"},
        @{en="al-ghadeer"; ar="الغدير"},
        @{en="eastern-mangroves"; ar="أشجار القرم الشرقية"},
        @{en="corniche-residences"; ar="مساكن الكورنيش"}
    )
    "Sharjah" = @(
        @{en="al-majaz"; ar="المجاز"},
        @{en="al-qasimia"; ar="القاسمية"},
        @{en="al-khan"; ar="الخان"},
        @{en="al-taawun"; ar="التعاون"},
        @{en="al-nud"; ar="النود"},
        @{en="al-ramtha"; ar="الرمثة"},
        @{en="al-suyoh"; ar="السيوح"},
        @{en="al-gharayen"; ar="الغرائن"},
        @{en="al-mowaihat"; ar="المويهات"},
        @{en="al-rahmaniya"; ar="الرحمانية"},
        @{en="al-ghafiya"; ar="الغافية"},
        @{en="wasit"; ar="واسط"},
        @{en="al-dhaid"; ar="الذيد"},
        @{en="mleiha"; ar="مليحة"},
        @{en="al-madam"; ar="المدام"}
    )
}

$services = @(
    @{en="winch"; ar="ونش"},
    @{en="tires"; ar="إطارات"},
    @{en="battery"; ar="بطاريات"},
    @{en="lockout"; ar="فتح سيارات"},
    @{en="emergency"; ar="خدمات طوارئ"},
    @{en="roadside"; ar="مساعدة الطريق"}
)

function Generate-Page {
    param(
        [string]$areaEn,
        [string]$areaAr,
        [string]$emirate,
        [string]$service
    )
    
    $filename = "$areaEn-$service.html"
    $title = "$service $areaAr | خدمة 24 ساعة | 0561309910"
    
    $content = @"
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="google-site-verification" content="dsc8b6htf-6C2kIZvYD6XormjVfEFmTzbAJv7_SBlQ0" />
    <meta name="description" content="$service $areaAr $emirate - خدمة 24 ساعة - اتصل 0561309910">
    <meta name="keywords" content="$service $areaAr, $service $emirate, خدمات سيارات $areaAr">
    <title>$title</title>
    <link rel="stylesheet" href="styles.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@300;400;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <header class="header">
        <div class="container">
            <div class="nav-brand">
                <h1>$service $areaAr</h1>
                <span>خدمة 24 ساعة</span>
            </div>
            <nav class="nav">
                <ul>
                    <li><a href="index.html">الرئيسية</a></li>
                    <li><a href="#services">خدماتنا</a></li>
                </ul>
            </nav>
            <div class="contact-info">
                <a href="tel:0561309910" class="phone-btn">
                    <i class="fas fa-phone"></i>
                    0561309910
                </a>
            </div>
        </div>
    </header>

    <section class="hero">
        <div class="hero-content">
            <h2>$service $areaAr $emirate - خدمة متخصصة</h2>
            <p>أسرع $service في $areaAr $emirate - نصل إليك خلال 15 دقيقة</p>
            <div class="hero-buttons">
                <a href="tel:0561309910" class="btn-primary">اتصل الآن - $areaAr</a>
                <a href="https://wa.me/971561309910?text=أحتاج $service في $areaAr" class="btn-whatsapp" target="_blank">
                    <i class="fab fa-whatsapp"></i>
                    واتساب - $areaAr
                </a>
            </div>
        </div>
    </section>

    <section class="services">
        <div class="container">
            <h2>$service $areaAr $emirate</h2>
            <div class="services-grid">
                <div class="service-card">
                    <i class="fas fa-truck"></i>
                    <h3>$service سريع في $areaAr</h3>
                    <p>خدمة $service متخصصة في $areaAr $emirate على مدار الساعة</p>
                </div>
            </div>
        </div>
    </section>

    <section class="emergency">
        <div class="container">
            <div class="emergency-content">
                <h2>$service طوارئ $areaAr - 24 ساعة</h2>
                <p>خدمة $service سريعة في $areaAr $emirate</p>
                <div class="contact-buttons">
                    <a href="tel:0561309910" class="emergency-btn">
                        <i class="fas fa-phone-alt"></i>
                        $service $areaAr: 0561309910
                    </a>
                </div>
            </div>
        </div>
    </section>

    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>$service $areaAr</h3>
                    <p>أفضل $service في $areaAr $emirate</p>
                </div>
                <div class="footer-section">
                    <h4>اتصل بنا</h4>
                    <p><i class="fas fa-phone"></i> 0561309910</p>
                </div>
            </div>
        </div>
    </footer>

    <script src="script.js"></script>
</body>
</html>
"@

    $content | Out-File -FilePath $filename -Encoding UTF8
    Write-Host "Created: $filename"
}

# Generate pages for each area and service combination
Write-Host "Generating UAE Car Service Website Pages..."

$pageCount = 0

foreach ($emirate in $areas.Keys) {
    foreach ($area in $areas[$emirate]) {
        foreach ($service in $services) {
            Generate-Page -areaEn $area.en -areaAr $area.ar -emirate $emirate -service $service.ar
            $pageCount++
        }
    }
}

Write-Host "Generated $pageCount pages successfully!"
Write-Host "UAE Car Service Website is ready with comprehensive coverage!"