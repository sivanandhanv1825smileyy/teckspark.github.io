```html
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>QuickFix Mobiles</title>

<style>
/* EDIT ZONE 1: COLOURS AND FONTS */
:root {
  --main-color: #1E3A8A;
  --background-color: #F1F5F9;
  --accent-color: #C2410C;
  --text-color: #1F2937;
  --heading-font: "Trebuchet MS", sans-serif;
  --body-font: Verdana, sans-serif;
  --corner: 12px;

  /* EDIT ZONE 2: ANIMATION */
  --fade-time: 0.8s;
  --fade-distance: 40px;
  --hover-time: 0.3s;
  --hover-lift: -8px;
}

* {
  box-sizing: border-box;
  scroll-behavior: smooth;
}

body {
  margin: 0;
  font-family: var(--body-font);
  background: var(--background-color);
  color: var(--text-color);
}

h1, h2, h3 {
  font-family: var(--heading-font);
}

header {
  background: white;
  padding: 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  position: sticky;
  top: 0;
}

.logo {
  color: var(--main-color);
  font-size: 22px;
  font-weight: bold;
}

nav a {
  margin: 10px;
  text-decoration: none;
  color: var(--text-color);
}

nav a:hover {
  color: var(--accent-color);
}

section {
  padding: 60px 20px;
  text-align: center;
  opacity: 0;
  transform: translateY(var(--fade-distance));
  transition: opacity var(--fade-time),
              transform var(--fade-time);
}

section.visible {
  opacity: 1;
  transform: translateY(0);
}

.hero {
  background: var(--main-color);
  color: white;
  padding: 100px 20px;
}

.hero h1 {
  font-size: 40px;
}

.btn {
  display: inline-block;
  background: var(--accent-color);
  color: white;
  padding: 12px 25px;
  border-radius: var(--corner);
  text-decoration: none;
  margin-top: 15px;
}

.btn:hover {
  background: var(--main-color);
}

.container {
  max-width: 1100px;
  margin: auto;
}

.about-box {
  background: white;
  padding: 25px;
  border-radius: var(--corner);
}

.services {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
}

.card {
  background: white;
  padding: 25px;
  border-radius: var(--corner);
  transition: transform var(--hover-time);
}

.card:hover {
  transform: translateY(var(--hover-lift));
}

.card h3 {
  color: var(--main-color);
}

.price {
  color: var(--accent-color);
  font-weight: bold;
  font-size: 20px;
}

.hours-box {
  background: white;
  padding: 30px;
  border-radius: var(--corner);
}

.status {
  font-weight: bold;
  padding: 10px;
  display: inline-block;
  border-radius: var(--corner);
}

.open {
  color: green;
}

.closed {
  color: red;
}

details {
  background: white;
  padding: 20px;
  margin: 12px auto;
  max-width: 700px;
  border-radius: var(--corner);
  text-align: left;
}

summary {
  cursor: pointer;
  color: var(--main-color);
  font-weight: bold;
}

.contact-box {
  background: white;
  padding: 30px;
  border-radius: var(--corner);
}

footer {
  background: var(--main-color);
  color: white;
  padding: 25px;
  text-align: center;
}

@media(max-width: 700px) {
  header {
    flex-direction: column;
  }

  nav a {
    display: inline-block;
    margin: 5px;
  }

  .services {
    grid-template-columns: 1fr;
  }

  .hero h1 {
    font-size: 30px;
  }
}
</style>
</head>

<body>

<!-- HEADER SECTION -->
<header>
  <div class="logo">📱 QuickFix Mobiles</div>

  <nav>
    <a href="#home">Home</a>
    <a href="#about">About</a>
    <a href="#services">Services</a>
    <a href="#hours">Hours</a>
    <a href="#faqs">FAQs</a>
    <a href="#contact">Contact</a>
  </nav>
</header>

<!-- HERO SECTION -->
<section class="hero visible" id="home">
  <div class="container">
    <h1>Your phone, fixed the same day</h1>
    <p>Fast and simple mobile repair services.</p>
    <a href="#services" class="btn">See Our Services</a>
  </div>
</section>

<!-- ABOUT SECTION -->
<section id="about">
  <div class="container">
    <h2>About Us</h2>
    <div class="about-box">
      <p>
        Welcome to QuickFix Mobiles!
        We provide mobile repair services for students
        and families nearby.
      </p>
    </div>
  </div>
</section>

<!-- SERVICES SECTION -->
<section id="services">
  <div class="container">
    <h2>Our Services</h2>

    <div class="services">

      <div class="card">
        <h3>📱 Screen Replacement</h3>
        <p>Screen repair service.</p>
        <p class="price">Rs. 1500</p>
      </div>

      <div class="card">
        <h3>🔋 Battery Change</h3>
        <p>Battery replacement.</p>
        <p class="price">Rs. 800</p>
      </div>

      <div class="card">
        <h3>🔌 Charging Port Repair</h3>
        <p>Charging port repair.</p>
        <p class="price">Rs. 500</p>
      </div>

      <div class="card">
        <h3>⚙️ Software Update</h3>
        <p>Mobile software update.</p>
        <p class="price">Rs. 300</p>
      </div>

    </div>
  </div>
</section>

<!-- OPENING HOURS SECTION -->
<section id="hours">
  <div class="container">
    <h2>Opening Hours</h2>

    <div class="hours-box">
      <p>Monday to Sunday</p>
      <h3>10 AM - 8 PM</h3>
      <p id="shopStatus" class="status">Checking...</p>
    </div>
  </div>
</section>

<!-- FAQ SECTION -->
<section id="faqs">
  <div class="container">
    <h2>Frequently Asked Questions</h2>

    <details>
      <summary>What are your opening hours?</summary>
      <p>We are open every day from 10 AM to 8 PM.</p>
    </details>

    <details>
      <summary>How much is screen replacement?</summary>
      <p>Screen replacement costs Rs. 1500.</p>
    </details>

    <details>
      <summary>Where is your shop located?</summary>
      <p>Add details here.</p>
    </details>

  </div>
</section>

<!-- CONTACT SECTION -->
<section id="contact">
  <div class="container">
    <h2>Contact Us</h2>

    <div class="contact-box">
      <p>📍 Address: Add details here</p>
      <p>📞 Phone: Add details here</p>
      <p>🕒 Every day: 10 AM - 8 PM</p>
    </div>
  </div>
</section>

<!-- FOOTER SECTION -->
<footer>
  <p>© 2026 QuickFix Mobiles</p>
  <p>Your phone, fixed the same day.</p>
</footer>

<script>

// EDIT ZONE 3: SETTINGS
const FADE_START = 0.2;
const OPEN_HOUR = 10;
const CLOSE_HOUR = 20;

// OPEN OR CLOSED STATUS
function updateStatus() {
  let hour = new Date().getHours();
  let status = document.getElementById("shopStatus");

  if (hour >= OPEN_HOUR && hour < CLOSE_HOUR) {
    status.innerHTML = "🟢 Open now";
    status.className = "status open";
  } else {
    status.innerHTML = "🔴 Closed";
    status.className = "status closed";
  }
}

updateStatus();
setInterval(updateStatus, 60000);

// SCROLL ANIMATION
let sections = document.querySelectorAll("section");

let observer = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.classList.add("visible");
    }
  });
}, {
  threshold: FADE_START
});

sections.forEach(section => {
  observer.observe(section);
});

</script>

</body>
</html>
```
