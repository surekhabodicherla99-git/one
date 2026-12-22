<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>NexusShop · redesigned e‑commerce</title>

  <!-- Fonts & Icons -->
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

  <style>
    /* ========== RESET & VARIABLES ========== */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    :root {
      --bg: #fbfcfd;
      --surface: #ffffff;
      --surface-2: #f4f6fa;
      --primary: #4361ee;
      --primary-dark: #3a53d0;
      --primary-soft: #eef1fe;
      --accent: #f72585;
      --accent-soft: #fff0f7;
      --text: #16213e;
      --text-muted: #6b7a99;
      --border: #e8ecf4;
      --success: #06d6a0;
      --radius-lg: 22px;
      --radius-md: 16px;
      --radius-sm: 12px;
      --shadow-sm: 0 2px 8px rgba(22, 33, 62, 0.04);
      --shadow-md: 0 8px 24px rgba(22, 33, 62, 0.07);
      --shadow-lg: 0 20px 48px rgba(22, 33, 62, 0.12);
      --transition: 0.22s cubic-bezier(0.4, 0, 0.2, 1);
    }

    body {
      font-family: 'Plus Jakarta Sans', system-ui, -apple-system, sans-serif;
      background: var(--bg);
      color: var(--text);
      line-height: 1.55;
      -webkit-font-smoothing: antialiased;
      min-height: 100vh;
    }

    .wrap {
      max-width: 1320px;
      margin: 0 auto;
      padding: 0 1.5rem;
    }

    button {
      font-family: inherit;
      cursor: pointer;
      border: none;
      background: none;
      transition: var(--transition);
    }

    /* ========== TOP NAVBAR ========== */
    .navbar {
      position: sticky;
      top: 0;
      z-index: 100;
      background: rgba(255, 255, 255, 0.85);
      backdrop-filter: blur(16px);
      border-bottom: 1px solid var(--border);
    }

    .navbar-inner {
      display: flex;
      align-items: center;
      gap: 1.5rem;
      height: 76px;
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 0.65rem;
      flex-shrink: 0;
    }

    .brand-mark {
      width: 42px;
      height: 42px;
      border-radius: 14px;
      background: linear-gradient(135deg, var(--primary), var(--accent));
      color: #fff;
      display: grid;
      place-items: center;
      font-size: 1.25rem;
      box-shadow: 0 8px 18px rgba(67, 97, 238, 0.28);
    }

    .brand-name {
      font-weight: 800;
      font-size: 1.35rem;
      letter-spacing: -0.03em;
    }

    .brand-name em {
      font-style: normal;
      color: var(--accent);
    }

    .nav-links {
      display: flex;
      gap: 0.25rem;
      margin-left: 0.5rem;
    }

    .nav-links a {
      text-decoration: none;
      color: var(--text-muted);
      font-weight: 600;
      font-size: 0.9rem;
      padding: 0.5rem 0.9rem;
      border-radius: 10px;
      transition: var(--transition);
    }

    .nav-links a:hover,
    .nav-links a.active {
      color: var(--primary);
      background: var(--primary-soft);
    }

    .nav-search {
      flex: 1;
      max-width: 380px;
      margin-left: auto;
      display: flex;
      align-items: center;
      background: var(--surface-2);
      border-radius: 14px;
      padding: 0 1rem;
      height: 46px;
      border: 1.5px solid transparent;
      transition: var(--transition);
    }

    .nav-search:focus-within {
      border-color: var(--primary);
      background: var(--surface);
      box-shadow: 0 0 0 4px var(--primary-soft);
    }

    .nav-search i {
      color: var(--text-muted);
      margin-right: 0.6rem;
      font-size: 0.95rem;
    }

    .nav-search input {
      border: none;
      background: transparent;
      outline: none;
      font-family: inherit;
      font-size: 0.92rem;
      width: 100%;
      color: var(--text);
    }

    .nav-actions {
      display: flex;
      align-items: center;
      gap: 0.6rem;
      flex-shrink: 0;
    }

    .nav-btn {
      width: 46px;
      height: 46px;
      border-radius: 14px;
      display: grid;
      place-items: center;
      font-size: 1.05rem;
      color: var(--text);
      background: var(--surface-2);
      position: relative;
      transition: var(--transition);
    }

    .nav-btn:hover {
      background: var(--primary-soft);
      color: var(--primary);
    }

    .nav-btn .dot {
      position: absolute;
      top: 10px;
      right: 11px;
      width: 8px;
      height: 8px;
      background: var(--accent);
      border-radius: 50%;
      border: 2px solid #fff;
    }

    .cart-pill {
      display: flex;
      align-items: center;
      gap: 0.5rem;
      height: 46px;
      padding: 0 1.1rem;
      border-radius: 14px;
      background: var(--primary);
      color: #fff;
      font-weight: 700;
      font-size: 0.88rem;
      box-shadow: 0 8px 18px rgba(67, 97, 238, 0.28);
    }

    .cart-pill:hover {
      background: var(--primary-dark);
      transform: translateY(-1px);
    }

    .cart-pill .count {
      background: rgba(255, 255, 255, 0.25);
      padding: 0.05rem 0.55rem;
      border-radius: 999px;
      font-size: 0.78rem;
    }

    /* ========== HERO ========== */
    .hero {
      margin: 2rem 0 2.5rem;
      border-radius: var(--radius-lg);
      background: linear-gradient(120deg, var(--primary) 0%, #6b7cff 45%, var(--accent) 120%);
      color: #fff;
      padding: 2.75rem 3rem;
      position: relative;
      overflow: hidden;
      box-shadow: var(--shadow-lg);
    }

    .hero::after {
      content: '';
      position: absolute;
      right: -60px;
      top: -60px;
      width: 260px;
      height: 260px;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.12);
    }

    .hero::before {
      content: '';
      position: absolute;
      right: 80px;
      bottom: -80px;
      width: 180px;
      height: 180px;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.1);
    }

    .hero-badge {
      display: inline-flex;
      align-items: center;
      gap: 0.4rem;
      background: rgba(255, 255, 255, 0.18);
      padding: 0.35rem 0.9rem;
      border-radius: 999px;
      font-size: 0.78rem;
      font-weight: 700;
      letter-spacing: 0.02em;
      margin-bottom: 1rem;
      backdrop-filter: blur(4px);
    }

    .hero h1 {
      font-size: 2.2rem;
      font-weight: 800;
      letter-spacing: -0.03em;
      line-height: 1.15;
      max-width: 560px;
      margin-bottom: 0.85rem;
    }

    .hero p {
      font-size: 1rem;
      opacity: 0.9;
      max-width: 460px;
      margin-bottom: 1.6rem;
    }

    .hero-cta {
      display: inline-flex;
      align-items: center;
      gap: 0.6rem;
      background: #fff;
      color: var(--primary);
      font-weight: 700;
      font-size: 0.92rem;
      padding: 0.85rem 1.6rem;
      border-radius: 14px;
      box-shadow: 0 10px 24px rgba(0, 0, 0, 0.14);
    }

    .hero-cta:hover {
      transform: translateY(-2px);
      box-shadow: 0 14px 28px rgba(0, 0, 0, 0.18);
    }

    /* ========== TOOLBAR ========== */
    .toolbar {
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      align-items: center;
      gap: 1rem;
      margin-bottom: 1.5rem;
    }

    .toolbar h2 {
      font-size: 1.45rem;
      font-weight: 800;
      letter-spacing: -0.02em;
      display: flex;
      align-items: center;
      gap: 0.75rem;
    }

    .toolbar h2 .total {
      font-size: 0.78rem;
      font-weight: 700;
      color: var(--primary);
      background: var(--primary-soft);
      padding: 0.25rem 0.75rem;
      border-radius: 999px;
    }

    .filters {
      display: flex;
      gap: 0.5rem;
      flex-wrap: wrap;
    }

    .filter-chip {
      background: var(--surface);
      border: 1.5px solid var(--border);
      color: var(--text-muted);
      font-weight: 600;
      font-size: 0.82rem;
      padding: 0.5rem 1rem;
      border-radius: 999px;
      transition: var(--transition);
    }

    .filter-chip:hover {
      border-color: var(--primary);
      color: var(--primary);
    }

    .filter-chip.active {
      background: var(--primary);
      border-color: var(--primary);
      color: #fff;
      box-shadow: 0 6px 14px rgba(67, 97, 238, 0.25);
    }

    /* ========== PRODUCT GRID ========== */
    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
      gap: 1.4rem;
      margin-bottom: 3rem;
    }

    .card {
      background: var(--surface);
      border-radius: var(--radius-md);
      border: 1px solid var(--border);
      padding: 1rem;
      display: flex;
      flex-direction: column;
      transition: var(--transition);
      position: relative;
      box-shadow: var(--shadow-sm);
    }

    .card:hover {
      box-shadow: var(--shadow-md);
      transform: translateY(-4px);
      border-color: #d6ddf0;
    }

    .card-media {
      height: 178px;
      border-radius: var(--radius-sm);
      background: linear-gradient(150deg, var(--surface-2), #eaeefb);
      display: grid;
      place-items: center;
      font-size: 3.4rem;
      color: var(--primary);
      margin-bottom: 1rem;
      position: relative;
      overflow: hidden;
      transition: var(--transition);
    }

    .card:hover .card-media {
      background: linear-gradient(150deg, var(--primary-soft), #e2e8ff);
      color: var(--primary-dark);
    }

    .ribbon {
      position: absolute;
      top: 12px;
      left: 12px;
      font-size: 0.65rem;
      font-weight: 800;
      text-transform: uppercase;
      letter-spacing: 0.05em;
      padding: 0.28rem 0.7rem;
      border-radius: 999px;
      background: var(--accent);
      color: #fff;
      box-shadow: 0 4px 10px rgba(247, 37, 133, 0.3);
    }

    .fav-btn {
      position: absolute;
      top: 10px;
      right: 10px;
      width: 36px;
      height: 36px;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.9);
      backdrop-filter: blur(4px);
      display: grid;
      place-items: center;
      color: var(--text-muted);
      font-size: 0.85rem;
      box-shadow: var(--shadow-sm);
    }

    .fav-btn:hover {
      color: var(--accent);
      transform: scale(1.1);
    }

    .card-name {
      font-weight: 700;
      font-size: 0.98rem;
      margin-bottom: 0.25rem;
      line-height: 1.3;
    }

    .card-cat {
      font-size: 0.78rem;
      color: var(--text-muted);
      font-weight: 500;
      margin-bottom: 0.65rem;
    }

    .card-price-row {
      display: flex;
      align-items: baseline;
      gap: 0.5rem;
      margin-bottom: 0.9rem;
      margin-top: auto;
    }

    .card-price {
      font-weight: 800;
      font-size: 1.15rem;
      color: var(--primary);
    }

    .card-old {
      font-size: 0.82rem;
      color: var(--text-muted);
      text-decoration: line-through;
    }

    .card-add {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 0.5rem;
      width: 100%;
      padding: 0.72rem;
      border-radius: 12px;
      background: var(--primary-soft);
      color: var(--primary);
      font-weight: 700;
      font-size: 0.85rem;
    }

    .card-add:hover {
      background: var(--primary);
      color: #fff;
      box-shadow: 0 8px 16px rgba(67, 97, 238, 0.28);
    }

    /* ========== CART DRAWER ========== */
    .drawer-overlay {
      position: fixed;
      inset: 0;
      background: rgba(22, 33, 62, 0.45);
      backdrop-filter: blur(3px);
      opacity: 0;
      pointer-events: none;
      transition: var(--transition);
      z-index: 200;
    }

    .drawer-overlay.open {
      opacity: 1;
      pointer-events: auto;
    }

    .drawer {
      position: fixed;
      top: 0;
      right: 0;
      height: 100dvh;
      width: 400px;
      max-width: 92vw;
      background: var(--surface);
      z-index: 201;
      display: flex;
      flex-direction: column;
      transform: translateX(105%);
      transition: transform 0.32s cubic-bezier(0.4, 0, 0.2, 1);
      box-shadow: -20px 0 60px rgba(22, 33, 62, 0.15);
    }

    .drawer.open {
      transform: translateX(0);
    }

    .drawer-head {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 1.4rem 1.5rem;
      border-bottom: 1px solid var(--border);
    }

    .drawer-head h3 {
      font-size: 1.15rem;
      font-weight: 800;
      display: flex;
      align-items: center;
      gap: 0.55rem;
    }

    .drawer-head h3 i {
      color: var(--primary);
    }

    .drawer-close {
      width: 38px;
      height: 38px;
      border-radius: 12px;
      background: var(--surface-2);
      display: grid;
      place-items: center;
      font-size: 1rem;
      color: var(--text-muted);
    }

    .drawer-close:hover {
      background: var(--accent-soft);
      color: var(--accent);
    }

    .drawer-body {
      flex: 1;
      overflow-y: auto;
      padding: 1rem 1.5rem;
      scrollbar-width: thin;
    }

    .drawer-body::-webkit-scrollbar { width: 6px; }
    .drawer-body::-webkit-scrollbar-thumb {
      background: #d6ddf0;
      border-radius: 999px;
    }

    .ci {
      display: flex;
      gap: 0.85rem;
      padding: 0.9rem 0;
      border-bottom: 1px solid var(--border);
      align-items: center;
    }

    .ci:last-child { border-bottom: none; }

    .ci-thumb {
      width: 58px;
      height: 58px;
      border-radius: 14px;
      background: var(--surface-2);
      display: grid;
      place-items: center;
      font-size: 1.6rem;
      color: var(--primary);
      flex-shrink: 0;
    }

    .ci-info { flex: 1; min-width: 0; }

    .ci-name {
      font-weight: 700;
      font-size: 0.86rem;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .ci-price {
      font-weight: 700;
      font-size: 0.85rem;
      color: var(--primary);
      margin-top: 0.15rem;
    }

    .ci-controls {
      display: flex;
      flex-direction: column;
      align-items: flex-end;
      gap: 0.4rem;
    }

    .stepper {
      display: flex;
      align-items: center;
      gap: 0.2rem;
      background: var(--surface-2);
      border-radius: 10px;
      padding: 0.15rem;
    }

    .stepper button {
      width: 26px;
      height: 26px;
      border-radius: 8px;
      background: var(--surface);
      color: var(--text);
      font-weight: 700;
      font-size: 0.85rem;
      display: grid;
      place-items: center;
      box-shadow: var(--shadow-sm);
    }

    .stepper button:hover {
      background: var(--primary);
      color: #fff;
    }

    .stepper span {
      min-width: 26px;
      text-align: center;
      font-weight: 700;
      font-size: 0.82rem;
    }

    .ci-remove {
      font-size: 0.72rem;
      color: var(--text-muted);
      font-weight: 600;
    }

    .ci-remove:hover { color: var(--accent); }

    .drawer-empty {
      text-align: center;
      padding: 3.5rem 1.5rem;
      color: var(--text-muted);
    }

    .drawer-empty i {
      font-size: 2.6rem;
      color: #d6ddf0;
      margin-bottom: 1rem;
      display: block;
    }

    .drawer-empty strong {
      display: block;
      color: var(--text);
      font-size: 1rem;
      margin-bottom: 0.3rem;
    }

    .drawer-foot {
      padding: 1.3rem 1.5rem 1.6rem;
      border-top: 1px solid var(--border);
      background: var(--surface);
    }

    .sum-line {
      display: flex;
      justify-content: space-between;
      font-size: 0.88rem;
      color: var(--text-muted);
      margin-bottom: 0.45rem;
    }

    .sum-line.grand {
      font-weight: 800;
      font-size: 1.15rem;
      color: var(--text);
      margin: 0.8rem 0 1.1rem;
      padding-top: 0.7rem;
      border-top: 1px dashed var(--border);
    }

    .checkout {
      width: 100%;
      padding: 0.95rem;
      border-radius: 14px;
      background: linear-gradient(135deg, var(--primary), var(--accent));
      color: #fff;
      font-weight: 800;
      font-size: 0.92rem;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 0.55rem;
      box-shadow: 0 10px 22px rgba(67, 97, 238, 0.3);
    }

    .checkout:hover {
      transform: translateY(-2px);
      box-shadow: 0 14px 26px rgba(67, 97, 238, 0.38);
    }

    .clear-link {
      display: block;
      text-align: center;
      font-size: 0.78rem;
      color: var(--text-muted);
      font-weight: 600;
      margin-top: 0.8rem;
    }

    .clear-link:hover { color: var(--accent); }

    /* ========== FOOTER ========== */
    .footer {
      border-top: 1px solid var(--border);
      padding: 2rem 0;
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      align-items: center;
      gap: 1rem;
      color: var(--text-muted);
      font-size: 0.85rem;
    }

    .footer-links {
      display: flex;
      gap: 1.5rem;
    }

    .footer-links a {
      color: var(--text-muted);
      text-decoration: none;
    }

    .footer-links a:hover { color: var(--primary); }

    /* ========== TOAST ========== */
    .toast {
      position: fixed;
      bottom: 28px;
      left: 50%;
      transform: translateX(-50%) translateY(120px);
      background: var(--text);
      color: #fff;
      padding: 0.85rem 1.4rem;
      border-radius: 14px;
      font-size: 0.86rem;
      font-weight: 600;
      box-shadow: var(--shadow-lg);
      z-index: 300;
      opacity: 0;
      transition: var(--transition);
      display: flex;
      align-items: center;
      gap: 0.6rem;
    }

    .toast.show {
      transform: translateX(-50%) translateY(0);
      opacity: 1;
    }

    .toast i { color: var(--success); }

    /* ========== RESPONSIVE ========== */
    @media (max-width: 980px) {
      .nav-links { display: none; }
      .nav-search { max-width: none; }
      .hero { padding: 2rem 1.75rem; }
      .hero h1 { font-size: 1.7rem; }
    }

    @media (max-width: 640px) {
      .wrap { padding: 0 1rem; }
      .navbar-inner { height: 66px; gap: 0.75rem; }
      .brand-name { font-size: 1.1rem; }
      .brand-mark { width: 36px; height: 36px; font-size: 1rem; }
      .nav-search { display: none; }
      .cart-pill span.label { display: none; }
      .cart-pill { padding: 0 0.85rem; }
      .hero { padding: 1.6rem 1.25rem; border-radius: var(--radius-md); }
      .hero h1 { font-size: 1.4rem; }
      .hero p { font-size: 0.88rem; }
      .product-grid {
        grid-template-columns: repeat(2, 1fr);
        gap: 0.85rem;
      }
      .card { padding: 0.75rem; }
      .card-media { height: 120px; font-size: 2.4rem; }
      .card-name { font-size: 0.82rem; }
      .card-price { font-size: 0.95rem; }
      .card-add { font-size: 0.75rem; padding: 0.6rem; }
      .toolbar h2 { font-size: 1.2rem; }
      .drawer { width: 100%; }
    }
  </style>
</head>
<body>

  <!-- ========== NAVBAR ========== -->
  <nav class="navbar">
    <div class="wrap navbar-inner">
      <div class="brand">
        <div class="brand-mark"><i class="fas fa-bag-shopping"></i></div>
        <div class="brand-name">Nexus<em>Shop</em></div>
      </div>

      <div class="nav-links">
        <a href="#" class="active">Shop</a>
        <a href="#">New</a>
        <a href="#">Deals</a>
        <a href="#">About</a>
      </div>

      <div class="nav-search">
        <i class="fas fa-search"></i>
        <input type="text" id="searchInput" placeholder="Search products…" aria-label="Search products">
      </div>

      <div class="nav-actions">
        <button class="nav-btn" aria-label="Wishlist">
          <i class="far fa-heart"></i>
        </button>
        <button class="cart-pill" id="openCartBtn" aria-label="Open cart">
          <i class="fas fa-cart-shopping"></i>
          <span class="label">Cart</span>
          <span class="count" id="cartCount">3</span>
        </button>
      </div>
    </div>
  </nav>

  <!-- ========== HERO ========== -->
  <div class="wrap">
    <section class="hero">
      <span class="hero-badge"><i class="fas fa-bolt"></i> Free shipping over $50</span>
      <h1>Everyday essentials,<br>thoughtfully picked.</h1>
      <p>Curated products that make life simpler — delivered fast, with a smile.</p>
      <button class="hero-cta" id="heroShopBtn">
        Start shopping <i class="fas fa-arrow-right"></i>
      </button>
    </section>
  </div>

  <!-- ========== MAIN ========== -->
  <main class="wrap">
    <div class="toolbar">
      <h2>
        Popular picks
        <span class="total" id="itemCountLabel">8 items</span>
      </h2>
      <div class="filters" id="filterBar">
        <button class="filter-chip active" data-filter="all">All</button>
        <button class="filter-chip" data-filter="audio">Audio</button>
        <button class="filter-chip" data-filter="wearables">Wearables</button>
        <button class="filter-chip" data-filter="accessories">Accessories</button>
      </div>
    </div>

    <div class="product-grid" id="productGrid"></div>
  </main>

  <!-- ========== CART DRAWER ========== -->
  <div class="drawer-overlay" id="drawerOverlay"></div>

  <aside class="drawer" id="cartDrawer" aria-label="Shopping cart">
    <div class="drawer-head">
      <h3><i class="fas fa-bag-shopping"></i> Your cart</h3>
      <button class="drawer-close" id="closeCartBtn" aria-label="Close cart">
        <i class="fas fa-xmark"></i>
      </button>
    </div>

    <div class="drawer-body" id="cartBody"></div>

    <div class="drawer-foot">
      <div class="sum-line">
        <span>Subtotal</span>
        <span id="subtotal">$0.00</span>
      </div>
      <div class="sum-line">
        <span>Shipping</span>
        <span id="shipping">Free</span>
      </div>
      <div class="sum-line grand">
        <span>Total</span>
        <span id="total">$0.00</span>
      </div>
      <button class="checkout" id="checkoutBtn">
        <i class="fas fa-lock"></i> Secure checkout
      </button>
      <a href="#" class="clear-link" id="clearCartBtn">Clear cart</a>
    </div>
  </aside>

  <!-- ========== TOAST ========== -->
  <div class="toast" id="toast">
    <i class="fas fa-circle-check"></i>
    <span id="toastMsg">Added to cart</span>
  </div>

  <!-- ========== FOOTER ========== -->
  <footer class="wrap footer">
    <div>© 2025 NexusShop · designed with care</div>
    <div class="footer-links">
      <a href="#">Help</a>
      <a href="#">Returns</a>
      <a href="#">Privacy</a>
    </div>
  </footer>

  <script>
    (function () {
      // ---------- PRODUCT DATA ----------
      const products = [
        { id: 1, name: 'Wireless Headphones', cat: 'audio', price: 79.99, old: 99.99, icon: 'fa-headphones', tag: 'Best seller' },
        { id: 2, name: 'Minimal Backpack', cat: 'accessories', price: 49.99, old: null, icon: 'fa-bag-shopping', tag: 'New' },
        { id: 3, name: 'Smart Watch', cat: 'wearables', price: 199.99, old: 249.99, icon: 'fa-clock', tag: 'Sale' },
        { id: 4, name: 'Ceramic Mug', cat: 'accessories', price: 14.99, old: null, icon: 'fa-mug-hot', tag: null },
        { id: 5, name: 'Desk Lamp', cat: 'accessories', price: 34.99, old: 42.99, icon: 'fa-lightbulb', tag: 'Eco' },
        { id: 6, name: 'Running Shoes', cat: 'wearables', price: 89.99, old: null, icon: 'fa-shoe-prints', tag: 'Popular' },
        { id: 7, name: 'Phone Case', cat: 'accessories', price: 19.99, old: 29.99, icon: 'fa-mobile-screen', tag: 'Sale' },
        { id: 8, name: 'Sunglasses', cat: 'accessories', price: 59.99, old: null, icon: 'fa-sun', tag: null },
      ];

      // ---------- STATE ----------
      let cart = [
        { id: 1, name: 'Wireless Headphones', price: 79.99, icon: 'fa-headphones', qty: 1 },
        { id: 3, name: 'Smart Watch', price: 199.99, icon: 'fa-clock', qty: 1 },
        { id: 4, name: 'Ceramic Mug', price: 14.99, icon: 'fa-mug-hot', qty: 1 },
      ];
      let activeFilter = 'all';
      let searchQuery = '';

      // ---------- DOM ----------
      const grid = document.getElementById('productGrid');
      const cartBody = document.getElementById('cartBody');
      const cartCount = document.getElementById('cartCount');
      const subtotalEl = document.getElementById('subtotal');
      const shippingEl = document.getElementById('shipping');
      const totalEl = document.getElementById('total');
      const itemCountLabel = document.getElementById('itemCountLabel');
      const drawer = document.getElementById('cartDrawer');
      const overlay = document.getElementById('drawerOverlay');
      const openCartBtn = document.getElementById('openCartBtn');
      const closeCartBtn = document.getElementById('closeCartBtn');
      const clearCartBtn = document.getElementById('clearCartBtn');
      const checkoutBtn = document.getElementById('checkoutBtn');
      const searchInput = document.getElementById('searchInput');
      const filterBar = document.getElementById('filterBar');
      const heroShopBtn = document.getElementById('heroShopBtn');
      const toast = document.getElementById('toast');
      const toastMsg = document.getElementById('toastMsg');

      const money = (n) => `$${n.toFixed(2)}`;

      // ---------- TOAST ----------
      let toastTimer;
      function showToast(msg) {
        toastMsg.textContent = msg;
        toast.classList.add('show');
        clearTimeout(toastTimer);
        toastTimer = setTimeout(() => toast.classList.remove('show'), 2000);
      }

      // ---------- DRAWER ----------
      function openDrawer() {
        drawer.classList.add('open');
        overlay.classList.add('open');
        document.body.style.overflow = 'hidden';
      }
      function closeDrawer() {
        drawer.classList.remove('open');
        overlay.classList.remove('open');
        document.body.style.overflow = '';
      }

      openCartBtn.addEventListener('click', openDrawer);
      closeCartBtn.addEventListener('click', closeDrawer);
      overlay.addEventListener('click', closeDrawer);
      document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape') closeDrawer();
      });

      // ---------- RENDER PRODUCTS ----------
      function renderProducts() {
        const q = searchQuery.trim().toLowerCase();
        const filtered = products.filter(p => {
          const matchesFilter = activeFilter === 'all' || p.cat === activeFilter;
          const matchesSearch = !q || p.name.toLowerCase().includes(q);
          return matchesFilter && matchesSearch;
        });

        itemCountLabel.textContent = `${filtered.length} item${filtered.length !== 1 ? 's' : ''}`;

        if (filtered.length === 0) {
          grid.innerHTML = `
            <div style="grid-column:1/-1;text-align:center;padding:3rem 1rem;color:var(--text-muted)">
              <i class="fas fa-magnifying-glass" style="font-size:2rem;opacity:.4;display:block;margin-bottom:.8rem"></i>
              No products found. Try a different search.
            </div>`;
         
