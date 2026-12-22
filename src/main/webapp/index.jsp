<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>NexusShop · friendly finds</title>

  <!-- Fonts & Icons -->
  <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;500;600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

  <style>
    /* ========== FRIENDLY REDESIGN ========== */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    :root {
      /* Warm, friendly palette – soft peach, mint, and cream */
      --bg: #fef9f4;
      --bg-card: #ffffff;
      --primary: #3d2c2e;         /* warm dark brown – gentle */
      --primary-soft: #5e4a4c;
      --accent: #f4a28c;          /* peach */
      --accent-soft: #fde5dc;
      --mint: #b8e0d2;            /* soft mint */
      --mint-soft: #e3f3ec;
      --text: #2e2526;
      --text-muted: #7b6c6e;
      --border: #f0e4df;
      --shadow-sm: 0 4px 12px rgba(61, 44, 46, 0.04);
      --shadow-md: 0 12px 28px -8px rgba(61, 44, 46, 0.1);
      --radius-sm: 1rem;
      --radius-md: 1.5rem;
      --radius-lg: 2.5rem;
      --radius-pill: 999px;
    }

    body {
      font-family: 'Inter', 'Quicksand', sans-serif;
      background: var(--bg);
      color: var(--text);
      line-height: 1.5;
      padding: 1.5rem;
      min-height: 100vh;
    }

    .container {
      max-width: 1280px;
      margin: 0 auto;
    }

    /* ========== HEADER ========== */
    .header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 1.5rem;
      margin-bottom: 2.5rem;
      padding: 0.75rem 0;
    }

    .logo {
      display: flex;
      align-items: center;
      gap: 0.65rem;
      font-family: 'Quicksand', sans-serif;
      font-weight: 700;
      font-size: 2rem;
      letter-spacing: -0.02em;
      color: var(--primary);
    }

    .logo i {
      color: var(--accent);
      font-size: 2.2rem;
      background: var(--accent-soft);
      padding: 0.5rem;
      border-radius: var(--radius-sm);
      transition: transform 0.2s;
    }

    .logo:hover i {
      transform: rotate(-5deg) scale(1.05);
    }

    .nav {
      display: flex;
      gap: 0.25rem;
      align-items: center;
      background: var(--bg-card);
      padding: 0.35rem;
      border-radius: var(--radius-pill);
      border: 1px solid var(--border);
      box-shadow: var(--shadow-sm);
    }

    .nav a {
      text-decoration: none;
      color: var(--text-muted);
      font-weight: 500;
      font-size: 0.95rem;
      padding: 0.55rem 1.2rem;
      border-radius: var(--radius-pill);
      transition: all 0.2s;
    }

    .nav a:hover {
      color: var(--primary);
      background: var(--accent-soft);
    }

    .nav a.active {
      background: var(--accent);
      color: white;
      font-weight: 600;
    }

    .header-actions {
      display: flex;
      gap: 0.75rem;
      align-items: center;
    }

    .icon-btn {
      background: var(--bg-card);
      border: 1px solid var(--border);
      border-radius: 50%;
      width: 3rem;
      height: 3rem;
      display: flex;
      align-items: center;
      justify-content: center;
      color: var(--primary);
      font-size: 1.15rem;
      cursor: pointer;
      box-shadow: var(--shadow-sm);
      transition: all 0.2s;
      position: relative;
    }

    .icon-btn:hover {
      background: var(--mint-soft);
      border-color: var(--mint);
      transform: translateY(-2px);
    }

    .cart-badge {
      position: absolute;
      top: -2px;
      right: -2px;
      background: var(--accent);
      color: white;
      font-size: 0.65rem;
      font-weight: 700;
      border-radius: 50%;
      width: 1.15rem;
      height: 1.15rem;
      display: flex;
      align-items: center;
      justify-content: center;
      border: 2px solid var(--bg-card);
    }

    /* ========== HERO ========== */
    .hero {
      display: grid;
      grid-template-columns: 1.1fr 0.9fr;
      gap: 2.5rem;
      align-items: center;
      background: linear-gradient(135deg, #fff7f0 0%, #ffffff 100%);
      border-radius: var(--radius-lg);
      padding: 3rem 3.5rem;
      margin-bottom: 3.5rem;
      box-shadow: var(--shadow-md);
      border: 1px solid var(--border);
      position: relative;
      overflow: hidden;
    }

    .hero::after {
      content: '';
      position: absolute;
      bottom: -60px;
      right: -60px;
      width: 220px;
      height: 220px;
      background: var(--mint-soft);
      border-radius: 50%;
      opacity: 0.6;
      pointer-events: none;
    }

    .hero-content {
      position: relative;
      z-index: 1;
    }

    .hero-content .eyebrow {
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      background: var(--mint-soft);
      color: var(--primary);
      font-weight: 600;
      font-size: 0.85rem;
      padding: 0.4rem 1rem;
      border-radius: var(--radius-pill);
      margin-bottom: 1.25rem;
      letter-spacing: 0.01em;
    }

    .hero-content .eyebrow i {
      color: var(--accent);
    }

    .hero-content h1 {
      font-family: 'Quicksand', sans-serif;
      font-size: 3.2rem;
      font-weight: 700;
      line-height: 1.15;
      letter-spacing: -0.02em;
      color: var(--primary);
      margin-bottom: 1.25rem;
    }

    .hero-content h1 span {
      color: var(--accent);
      position: relative;
      display: inline-block;
    }

    .hero-content h1 span::after {
      content: '';
      position: absolute;
      left: 0;
      bottom: 4px;
      width: 100%;
      height: 8px;
      background: var(--accent-soft);
      border-radius: 4px;
      z-index: -1;
    }

    .hero-content p {
      font-size: 1.1rem;
      color: var(--text-muted);
      margin-bottom: 2rem;
      max-width: 90%;
      line-height: 1.6;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      gap: 0.6rem;
      padding: 0.9rem 2rem;
      border-radius: var(--radius-pill);
      font-weight: 600;
      font-size: 1rem;
      border: none;
      cursor: pointer;
      transition: all 0.2s;
      background: var(--accent);
      color: white;
      box-shadow: 0 6px 16px rgba(244, 162, 140, 0.35);
      font-family: 'Inter', sans-serif;
    }

    .btn i {
      font-size: 1rem;
    }

    .btn:hover {
      background: #e88f77;
      transform: translateY(-2px);
      box-shadow: 0 10px 22px rgba(244, 162, 140, 0.45);
    }

    .btn-outline {
      background: transparent;
      color: var(--primary);
      border: 1.5px solid var(--border);
      box-shadow: none;
    }

    .btn-outline:hover {
      background: var(--mint-soft);
      border-color: var(--mint);
      box-shadow: none;
    }

    .hero-visual {
      position: relative;
      z-index: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 280px;
    }

    .hero-visual .blob {
      background: var(--accent-soft);
      border-radius: 42% 58% 70% 30% / 45% 55% 45% 55%;
      width: 280px;
      height: 280px;
      display: flex;
      align-items: center;
      justify-content: center;
      animation: float 6s ease-in-out infinite;
      box-shadow: inset 0 0 0 8px rgba(255, 255, 255, 0.6);
    }

    .hero-visual .blob i {
      font-size: 6.5rem;
      color: var(--accent);
      filter: drop-shadow(0 8px 14px rgba(244, 162, 140, 0.3));
    }

    @keyframes float {
      0%, 100% { transform: translateY(0px) rotate(0deg); }
      50% { transform: translateY(-12px) rotate(3deg); }
    }

    /* ========== SECTION TITLES ========== */
    .section-title {
      display: flex;
      align-items: baseline;
      justify-content: space-between;
      margin-bottom: 1.8rem;
    }

    .section-title h2 {
      font-family: 'Quicksand', sans-serif;
      font-size: 2rem;
      font-weight: 700;
      letter-spacing: -0.02em;
      color: var(--primary);
      display: flex;
      align-items: center;
      gap: 0.6rem;
    }

    .section-title h2 i {
      color: var(--accent);
      font-size: 1.6rem;
    }

    .section-title a {
      text-decoration: none;
      font-weight: 600;
      color: var(--accent);
      display: flex;
      align-items: center;
      gap: 0.4rem;
      font-size: 0.95rem;
      padding: 0.4rem 1rem;
      border-radius: var(--radius-pill);
      transition: background 0.2s;
    }

    .section-title a:hover {
      background: var(--accent-soft);
    }

    /* ========== PRODUCT GRID ========== */
    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
      gap: 1.8rem;
      margin-bottom: 3.5rem;
    }

    .product-card {
      background: var(--bg-card);
      border-radius: var(--radius-md);
      padding: 1.5rem 1.25rem 1.5rem;
      border: 1px solid var(--border);
      box-shadow: var(--shadow-sm);
      transition: all 0.3s ease;
      display: flex;
      flex-direction: column;
      position: relative;
      overflow: hidden;
    }

    .product-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 5px;
      background: var(--mint);
      opacity: 0;
      transition: opacity 0.3s;
    }

    .product-card:hover {
      transform: translateY(-8px) rotate(-0.5deg);
      box-shadow: var(--shadow-md);
      border-color: var(--accent-soft);
    }

    .product-card:hover::before {
      opacity: 1;
    }

    .product-badge {
      position: absolute;
      top: 1rem;
      right: 1rem;
      background: var(--mint);
      color: var(--primary);
      font-size: 0.7rem;
      font-weight: 700;
      padding: 0.3rem 0.85rem;
      border-radius: var(--radius-pill);
      letter-spacing: 0.02em;
      text-transform: uppercase;
      z-index: 1;
    }

    .product-badge.hot {
      background: var(--accent-soft);
      color: var(--primary);
    }

    .product-icon {
      background: var(--bg);
      border-radius: var(--radius-md);
      width: 100%;
      aspect-ratio: 1/1;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 3.8rem;
      color: var(--accent);
      margin-bottom: 1.25rem;
      transition: all 0.3s;
      border: 1px solid var(--border);
    }

    .product-card:hover .product-icon {
      background: var(--accent-soft);
      transform: scale(1.02);
    }

    .product-title {
      font-family: 'Quicksand', sans-serif;
      font-weight: 700;
      font-size: 1.25rem;
      color: var(--primary);
      margin-bottom: 0.35rem;
    }

    .product-desc {
      font-size: 0.9rem;
      color: var(--text-muted);
      margin-bottom: 1.25rem;
      line-height: 1.5;
      flex: 1;
    }

    .product-footer {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-top: auto;
    }

    .price {
      font-weight: 700;
      font-size: 1.35rem;
      color: var(--primary);
      letter-spacing: -0.02em;
      font-family: 'Quicksand', sans-serif;
    }

    .price small {
      font-weight: 400;
      font-size: 0.8rem;
      color: var(--text-muted);
    }

    .add-btn {
      background: var(--mint-soft);
      border: 1px solid var(--mint);
      border-radius: 50%;
      width: 2.75rem;
      height: 2.75rem;
      display: flex;
      align-items: center;
      justify-content: center;
      color: var(--primary);
      font-size: 1rem;
      cursor: pointer;
      transition: all 0.2s;
    }

    .add-btn:hover {
      background: var(--accent);
      border-color: var(--accent);
      color: white;
      transform: scale(1.1) rotate(90deg);
    }

    /* ========== PERKS / TRUST ========== */
    .perks {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 2rem;
      background: linear-gradient(135deg, var(--mint-soft), #ffffff);
      border-radius: var(--radius-lg);
      padding: 2.5rem 3rem;
      border: 1px solid var(--border);
      box-shadow: var(--shadow-sm);
      margin-bottom: 3.5rem;
    }

    .perk-item {
      display: flex;
      align-items: center;
      gap: 1.2rem;
    }

    .perk-icon {
      background: var(--bg-card);
      border-radius: var(--radius-md);
      width: 3.8rem;
      height: 3.8rem;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.7rem;
      color: var(--accent);
      flex-shrink: 0;
      box-shadow: var(--shadow-sm);
      border: 1px solid var(--border);
      transition: transform 0.2s;
    }

    .perk-item:hover .perk-icon {
      transform: scale(1.08) rotate(-4deg);
    }

    .perk-text h4 {
      font-family: 'Quicksand', sans-serif;
      font-weight: 700;
      font-size: 1.1rem;
      color: var(--primary);
      margin-bottom: 0.2rem;
    }

    .perk-text p {
      font-size: 0.9rem;
      color: var(--text-muted);
      line-height: 1.4;
    }

    /* ========== FOOTER ========== */
    .footer {
      text-align: center;
      padding: 2rem 0 1rem;
      border-top: 1px solid var(--border);
      color: var(--text-muted);
      font-size: 0.9rem;
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      align-items: center;
    }

    .footer-links {
      display: flex;
      gap: 1.5rem;
    }

    .footer-links a {
      text-decoration: none;
      color: var(--text-muted);
      transition: color 0.2s;
    }

    .footer-links a:hover {
      color: var(--accent);
    }

    /* ========== RESPONSIVE ========== */
    @media (max-width: 900px) {
      .hero {
        grid-template-columns: 1fr;
        padding: 2rem;
        text-align: center;
      }
      .hero-content p {
        max-width: 100%;
        margin-left: auto;
        margin-right: auto;
      }
      .hero-content .eyebrow {
        margin-left: auto;
        margin-right: auto;
      }
      .hero-visual {
        min-height: 200px;
      }
      .hero-visual .blob {
        width: 200px;
        height: 200px;
      }
      .hero-visual .blob i {
        font-size: 4.5rem;
      }
      .perks {
        grid-template-columns: 1fr;
        gap: 1.5rem;
        padding: 1.8rem;
      }
    }

    @media (max-width: 650px) {
      body {
        padding: 1rem;
      }
      .header {
        flex-direction: column;
        align-items: stretch;
        gap: 1rem;
      }
      .nav {
        justify-content: center;
        flex-wrap: wrap;
      }
      .header-actions {
        justify-content: flex-end;
      }
      .hero-content h1 {
        font-size: 2.2rem;
      }
      .section-title {
        flex-direction: column;
        gap: 0.5rem;
        align-items: flex-start;
      }
      .footer {
        flex-direction: column;
        gap: 1rem;
      }
    }

    /* subtle animation for cards */
    .product-card {
      animation: fadeInUp 0.5s ease backwards;
    }
    .product-card:nth-child(1) { animation-delay: 0.05s; }
    .product-card:nth-child(2) { animation-delay: 0.1s; }
    .product-card:nth-child(3) { animation-delay: 0.15s; }
    .product-card:nth-child(4) { animation-delay: 0.2s; }

    @keyframes fadeInUp {
      from { opacity: 0; transform: translateY(16px); }
      to { opacity: 1; transform: translateY(0); }
    }
  </style>
</head>
<body>
  <div class="container">
    <!-- Header -->
    <header class="header">
      <div class="logo">
        <i class="fa-solid fa-seedling"></i> NexusShop
      </div>
      <nav class="nav">
        <a href="#" class="active">Home</a>
        <a href="#">Shop</a>
        <a href="#">Collections</a>
        <a href="#">About</a>
      </nav>
      <div class="header-actions">
        <div class="icon-btn" aria-label="Search">
          <i class="fa-solid fa-magnifying-glass"></i>
        </div>
        <div class="icon-btn" aria-label="Cart">
          <i class="fa-solid fa-bag-shopping"></i>
          <span class="cart-badge">3</span>
        </div>
      </div>
    </header>

    <!-- Hero -->
    <section class="hero">
      <div class="hero-content">
        <div class="eyebrow">
          <i class="fa-solid fa-star"></i> Thoughtfully curated
        </div>
        <h1>Friendly finds for <span>everyday joy</span></h1>
        <p>Curated essentials with a calm, thoughtful design. Discover products that make life simpler and brighter — just like a warm cup of tea.</p>
        <button class="btn">
          <i class="fa-solid fa-bag-shopping"></i> Shop now
        </button>
        <button class="btn btn-outline" style="margin-left: 0.75rem;">
          <i class="fa-regular fa-heart"></i> Explore
        </button>
      </div>
      <div class="hero-visual">
        <div class="blob">
          <i class="fa-solid fa-gem"></i>
        </div>
      </div>
    </section>

    <!-- Featured products -->
    <div class="section-title">
      <h2><i class="fa-solid fa-sparkles"></i> Featured picks</h2>
      <a href="#">View all <i class="fa-solid fa-arrow-right"></i></a>
    </div>

    <div class="product-grid">
      <!-- Card 1 -->
      <div class="product-card">
        <div class="product-badge">new</div>
        <div class="product-icon">
          <i class="fa-solid fa-headphones"></i>
        </div>
        <div class="product-title">Aura Headphones</div>
        <div class="product-desc">Wireless, noise‑cancelling, 30h battery. Soft ear cushions for all‑day comfort.</div>
        <div class="product-footer">
          <div class="price">$129 <small>.00</small></div>
          <div class="add-btn"><i class="fa-solid fa-plus"></i></div>
        </div>
      </div>

      <!-- Card 2 -->
      <div class="product-card">
        <div class="product-icon">
          <i class="fa-solid fa-mug-hot"></i>
        </div>
        <div class="product-title">Ceramic Mug</div>
        <div class="product-desc">Hand‑glazed stoneware, 350ml. Keeps drinks warm and feels great in hand.</div>
        <div class="product-footer">
          <div class="price">$24 <small>.50</small></div>
          <div class="add-btn"><i class="fa-solid fa-plus"></i></div>
        </div>
      </div>

      <!-- Card 3 -->
      <div class="product-card">
        <div class="product-badge hot">bestseller</div>
        <div class="product-icon">
          <i class="fa-solid fa-laptop"></i>
        </div>
        <div class="product-title">LiteBook Air</div>
        <div class="product-desc">Ultra‑light laptop sleeve with soft felt interior and magnetic closure.</div>
        <div class="product-footer">
          <div class="price">$49 <small>.00</small></div>
          <div class="add-btn"><i class="fa-solid fa-plus"></i></div>
        </div>
      </div>

      <!-- Card 4 -->
      <div class="product-card">
        <div class="product-icon">
          <i class="fa-solid fa-plant-wilt"></i>
        </div>
        <div class="product-title">Desk Plant</div>
        <div class="product-desc">Low‑maintenance green companion. Perfect for shelves and workspaces.</div>
        <div class="product-footer">
          <div class="price">$32 <small>.00</small></div>
          <div class="add-btn"><i class="fa-solid fa-plus"></i></div>
        </div>
      </div>
    </div>

    <!-- Perks / trust badges -->
    <section class="perks">
      <div class="perk-item">
        <div class="perk-icon"><i class="fa-solid fa-truck-fast"></i></div>
        <div class="perk-text">
          <h4>Free shipping</h4>
          <p>On all orders over $50</p>
        </div>
      </div>
      <div class="perk-item">
        <div class="perk-icon"><i class="fa-solid fa-rotate-left"></i></div>
        <div class="perk-text">
          <h4>30‑day returns</h4>
          <p>No questions asked</p>
        </div>
      </div>
      <div class="perk-item">
        <div class="perk-icon"><i class="fa-solid fa-headset"></i></div>
        <div class="perk-text">
          <h4>24/7 support</h4>
          <p>Real humans, always here</p>
        </div>
      </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
      <div>© 2025 NexusShop · friendly e‑commerce</div>
      <div class="footer-links">
        <a href="#">Privacy</a>
        <a href="#">Terms</a>
        <a href="#">Contact</a>
      </div>
    </footer>
  </div>
</body>
</html>
