<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Food Ordering System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%
        String flashMessage = (String) session.getAttribute("flashMessage");
        String flashType = (String) session.getAttribute("flashType");
        if (flashMessage != null) {
            session.removeAttribute("flashMessage");
            session.removeAttribute("flashType");
    %>
        <div class="flash-message <%= "success".equals(flashType) ? "success" : "error" %>">
            <%= flashMessage %>
        </div>
    <%
        }
    %>
    <header>
        <h1>🍽️ Online Food Ordering System</h1>
        <p class="tagline">Fresh bites, fast delivery, and a smoother mobile experience.</p>
        <nav>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
        </nav>
    </header>

    <main>
        <section class="hero">
            <div class="hero-copy">
                <span class="pill">🔥 Trending today</span>
                <h2>Welcome to Delicious Eats! 🍕</h2>
                <p>Order your favorite food online and get it delivered fast.</p>
            </div>
            <div class="hero-stats" aria-label="Highlights">
                <div>
                    <strong>30 min</strong>
                    <span>Average delivery</span>
                </div>
                <div>
                    <strong>6+</strong>
                    <span>Chef specials</span>
                </div>
            </div>
        </section>

        <section class="menu">
            <h2>Featured Menu 🍔</h2>
            <p class="section-note">Tap or click any item to highlight it and see a quick order summary.</p>
            <div class="menu-grid">
                <div class="card" data-name="Pizza" data-emoji="🍕" data-price="&#8377;200" data-desc="Cheesy and delicious pizza with your choice of toppings.">
                    <div class="card-icon">🍕</div>
                    <h3>Pizza</h3>
                    <p>Cheesy and delicious pizza with your choice of toppings.</p>
                    <p class="price">&#8377;200</p>
                    <button type="button">Order Now</button>
                </div>
                <div class="card" data-name="Burger" data-emoji="🍔" data-price="&#8377;150" data-desc="Juicy burger with fresh veggies and special sauce.">
                    <div class="card-icon">🍔</div>
                    <h3>Burger</h3>
                    <p>Juicy burger with fresh veggies and special sauce.</p>
                    <p class="price">&#8377;150</p>
                    <button type="button">Order Now</button>
                </div>
                <div class="card" data-name="Pasta" data-emoji="🍝" data-price="&#8377;180" data-desc="Authentic Italian pasta with rich tomato sauce.">
                    <div class="card-icon">🍝</div>
                    <h3>Pasta</h3>
                    <p>Authentic Italian pasta with rich tomato sauce.</p>
                    <p class="price">&#8377;180</p>
                    <button type="button">Order Now</button>
                </div>
                <div class="card" data-name="Salad" data-emoji="🥗" data-price="&#8377;120" data-desc="Fresh and healthy salad with organic ingredients.">
                    <div class="card-icon">🥗</div>
                    <h3>Salad</h3>
                    <p>Fresh and healthy salad with organic ingredients.</p>
                    <p class="price">&#8377;120</p>
                    <button type="button">Order Now</button>
                </div>
                <div class="card" data-name="Cake" data-emoji="🍰" data-price="&#8377;250" data-desc="Delicious chocolate cake for dessert lovers.">
                    <div class="card-icon">🍰</div>
                    <h3>Cake</h3>
                    <p>Delicious chocolate cake for dessert lovers.</p>
                    <p class="price">&#8377;250</p>
                    <button type="button">Order Now</button>
                </div>
                <div class="card" data-name="Coffee" data-emoji="☕" data-price="&#8377;80" data-desc="Hot and fresh coffee to start your day.">
                    <div class="card-icon">☕</div>
                    <h3>Coffee</h3>
                    <p>Hot and fresh coffee to start your day.</p>
                    <p class="price">&#8377;80</p>
                    <button type="button">Order Now</button>
                </div>
            </div>

            <div class="selection-panel" id="selectionPanel" aria-live="polite">
                <div>
                    <span class="selection-label">Selected item</span>
                    <h3 id="selectionTitle">Pizza</h3>
                    <p id="selectionDesc">Tap any menu card to preview it here.</p>
                </div>
                <div class="selection-meta">
                    <span id="selectionEmoji">🍕</span>
                    <strong id="selectionPrice">&#8377;200</strong>
                </div>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2026 Online Food Ordering System. All rights reserved.</p>
    </footer>

    <script>
        const cards = document.querySelectorAll('.card');
        const selectionTitle = document.getElementById('selectionTitle');
        const selectionDesc = document.getElementById('selectionDesc');
        const selectionEmoji = document.getElementById('selectionEmoji');
        const selectionPrice = document.getElementById('selectionPrice');

        function activateCard(card) {
            cards.forEach((item) => item.classList.remove('active'));
            card.classList.add('active');

            selectionTitle.textContent = card.dataset.name;
            selectionDesc.textContent = card.dataset.desc;
            selectionEmoji.textContent = card.dataset.emoji;
            selectionPrice.innerHTML = card.dataset.price;
        }

        cards.forEach((card) => {
            card.addEventListener('click', () => activateCard(card));
            card.querySelector('button').addEventListener('click', (event) => {
                event.stopPropagation();
                activateCard(card);
                document.getElementById('selectionPanel').scrollIntoView({ behavior: 'smooth', block: 'nearest' });
            });
        });
    </script>
</body>
</html>
