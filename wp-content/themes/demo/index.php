<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Website</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <header class="header">
        <div class="container">
            <nav class="nav">
                <a href="#" class="logo">MyBrand</a>
                <button class="mobile-menu-btn" id="mobileMenuBtn">
                    <span></span>
                    <span></span>
                    <span></span>
                </button>
                <ul class="nav-links" id="navLinks">
                    <li><a href="#home">Home</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="#services">Services</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <nav class="breadcrumb">
        <div class="container">
            <div class="breadcrumb-container">
                <a href="#" class="breadcrumb-item">Home</a>
                <span class="breadcrumb-separator">/</span>
                <span class="breadcrumb-current">Welcome</span>
            </div>
        </div>
    </nav>

    <main class="main-content">
        <section class="hero" id="home">
            <div class="container">
                <h1>Welcome to My Website</h1>
                <p>This is a complete responsive website with mobile-friendly navigation, breadcrumb navigation, and modern design.</p>
            </div>
        </section>

        <div class="container">
            <section class="content-section" id="about">
                <h2>About Us</h2>
                <p>We are a passionate team dedicated to creating amazing digital experiences. Our mission is to deliver high-quality solutions that exceed expectations and drive results for our clients.</p>
                
                <div class="cards-grid">
                    <div class="card">
                        <h3>Our Mission</h3>
                        <p>To provide innovative solutions that empower businesses to succeed in the digital age.</p>
                    </div>
                    <div class="card">
                        <h3>Our Vision</h3>
                        <p>To be the leading force in digital transformation and web development excellence.</p>
                    </div>
                    <div class="card">
                        <h3>Our Values</h3>
                        <p>Integrity, creativity, collaboration, and continuous improvement drive everything we do.</p>
                    </div>
                </div>
            </section>

            <section class="content-section" id="services">
                <h2>Our Services</h2>
                <p>We offer a comprehensive range of services to help your business grow and succeed in the digital landscape.</p>
                
                <div class="cards-grid">
                    <div class="card">
                        <h3>Web Development</h3>
                        <p>Custom websites and web applications built with modern technologies and best practices.</p>
                    </div>
                    <div class="card">
                        <h3>Mobile Apps</h3>
                        <p>Native and cross-platform mobile applications for iOS and Android devices.</p>
                    </div>
                    <div class="card">
                        <h3>UI/UX Design</h3>
                        <p>User-centered design solutions that create engaging and intuitive user experiences.</p>
                    </div>
                    <div class="card">
                        <h3>Digital Marketing</h3>
                        <p>Strategic digital marketing campaigns to boost your online presence and drive growth.</p>
                    </div>
                    <div class="card">
                        <h3>E-commerce Solutions</h3>
                        <p>Complete e-commerce platforms designed to maximize sales and customer satisfaction.</p>
                    </div>
                    <div class="card">
                        <h3>Consulting</h3>
                        <p>Expert guidance to help you make informed decisions about your digital strategy.</p>
                    </div>
                </div>
            </section>

            <section class="content-section" id="contact">
                <h2>Contact Us</h2>
                <p>Ready to start your next project? Get in touch with us today and let's discuss how we can help bring your vision to life.</p>
                
                <div class="cards-grid">
                    <div class="card">
                        <h3>Get In Touch</h3>
                        <p>Email: info@mybrand.com<br>
                        Phone: +1 (555) 123-4567<br>
                        Address: 123 Business St, City, State 12345</p>
                    </div>
                    <div class="card">
                        <h3>Business Hours</h3>
                        <p>Monday - Friday: 9:00 AM - 6:00 PM<br>
                        Saturday: 10:00 AM - 4:00 PM<br>
                        Sunday: Closed</p>
                    </div>
                </div>
            </section>
        </div>
    </main>

    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>MyBrand</h3>
                    <p>Creating amazing digital experiences since 2020. We specialize in web development, mobile apps, and digital solutions.</p>
                </div>
                <div class="footer-section">
                    <h3>Quick Links</h3>
                    <p><a href="#home">Home</a></p>
                    <p><a href="#about">About</a></p>
                    <p><a href="#services">Services</a></p>
                    <p><a href="#contact">Contact</a></p>
                </div>
                <div class="footer-section">
                    <h3>Services</h3>
                    <p><a href="#services">Web Development</a></p>
                    <p><a href="#services">Mobile Apps</a></p>
                    <p><a href="#services">UI/UX Design</a></p>
                    <p><a href="#services">Digital Marketing</a></p>
                </div>
                <div class="footer-section">
                    <h3>Connect</h3>
                    <p><a href="#">LinkedIn</a></p>
                    <p><a href="#">Twitter</a></p>
                    <p><a href="#">Facebook</a></p>
                    <p><a href="#">Instagram</a></p>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 MyBrand. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script src="js/script.js"></script>
</body>
</html>
