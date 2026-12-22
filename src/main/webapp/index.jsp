<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>NexusShop · friendly e‑commerce</title>

  <!-- Fonts & Icons -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

  <style>
    /* ========== ROOT VARIABLES (reimagined) ========== */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    :root {
      --bg: #f6f7f9;            /* soft neutral */
      --bg-card: #ffffff;
      --primary: #1e2b3c;       /* deep slate – friendly, not harsh */
      --primary-light: #2f4054;
      --accent: #e07a5f;        /* warm terra cotta */
      --accent-soft: #fae9e4;
      --text: #1f2a36;
      --text-light: #5b6f82;
      --border-light: #e2e8f0;
      --radius-md: 16px;
      --radius-sm: 10px;
      --shadow-sm: 0 4px 12px rgba(0, 0, 0, 0.03), 0 2px 6px rgba(0, 0, 0, 0.02);
      --shadow-md: 0 12px 28px -8px rgba(0, 0, 0, 0.08), 0 4px 12px rgba(0, 0, 0, 0.02);
      --transition: all 0.2s ease;
    }

    body {
      font-family: 'Inter', system-ui, -apple-system, sans-serif;
      background: var(--bg);
      color: var(--text);
      line-height: 1.5;
      -webkit-font-smoothing: antialiased;
      padding: 2rem 1rem;
    }

    /* ========== UTILITY ========== */
    .container {
      max-width: 1280px;
      margin: 0 auto;
    }

    .flex-row {
      display: flex;
      align-items: center;
      gap: 1rem;
    }

    .space-between {
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .text-muted {
      color: var(--text-light);
      font-size: 0.9rem;
    }

    .badge {
      background: var(--accent-soft);
      color: var(--accent);
      font-weight: 600;
      font-size: 0.75rem;
      padding: 0.25rem 0.75rem;
      border-radius: 100px;
      letter-spacing: 0.02em;
      display: inline-flex;
      align-items: center;
      gap: 0.3rem;
    }

    button, .btn {
      font-family: inherit;
      cursor: pointer;
      border: none;
      background: none;
      transition: var(--transition);
    }

    /* ========== HEADER ========== */
    .app-header {
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 2.5rem;
      background: var(--bg-card);
      padding: 1rem 1.75rem;
      border-radius: 60px;
      box-shadow: var(--shadow-sm);
      border: 1px solid rgba(255, 255, 255, 0.6);
      backdrop-filter: blur(4px);
    }

    .logo-area {
      display: flex;
      align-items: center;
      gap: 0.75rem;
    }

    .logo-icon {
      background: var(--primary);
      color: white;
      width: 40px;
      height: 40px;
      border-radius: 14px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.4rem;
      box-shadow: 0 6px 14px rgba(30, 43, 60, 0.15);
    }

    .logo-text {
      font-weight: 800;
      font-size: 1.5rem;
      letter-spacing: -0.02em;
      color: var(--primary);
    }

    .logo-text span {
      color: var(--accent);
      font-weight: 700;
    }

    .search-bar {
      display: flex;
      align-items: center;
      background: #f1f4f8;
      border-radius: 40px;
      padding: 0.5rem 1rem 0.5rem 1.25rem;
      min-width: 280px;
      border: 1px solid transparent;
      transition: var(--transition);
    }

    .search-bar:focus-within {
      border-color: var(--accent);
      background: white;
      box-shadow: 0 0 0 3px rgba(224, 122, 95, 0.15);
    }

    .search-bar i {
      color: var(--text-light);
      font-size: 1rem;
      margin-right: 0.6rem;
    }

    .search-bar input {
      border: none;
      background: transparent;
      outline: none;
      font-family: inherit;
      font-size: 0.95rem;
      width: 100%;
      padding: 0.3rem 0;
      color: var(--text);
    }

    .search-bar input::placeholder {
      color: #9aaebb;
    }

    .header-actions {
      display: flex;
      align-items: center;
      gap: 0.75rem;
    }

    .icon-btn {
      background: white;
      width: 44px;
      height: 44px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.2rem;
      color: var(--primary);
      border: 1px solid var(--border-light);
      transition: var(--transition);
      position: relative;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.02);
    }

    .icon-btn:hover {
      border-color: var(--accent);
      color: var(--accent);
      transform: translateY(-1px);
    }

    .cart-count {
      position: absolute;
      top: -2px;
      right: -2px;
      background: var(--accent);
      color: white;
      font-size: 0.65rem;
      font-weight: 700;
      width: 18px;
      height: 18px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      border: 2px solid white;
      line-height: 1;
    }

    /* ========== MAIN GRID ========== */
    .shop-layout {
      display: grid;
      grid-template-columns: 1fr 340px;
      gap: 2rem;
      align-items: start;
    }

    /* ---- product section ---- */
    .product-section {
      width: 100%;
    }

    .section-header {
      display: flex;
      justify-content: space-between;
      align-items: baseline;
      margin-bottom: 1.5rem;
    }

    .section-header h2 {
      font-weight: 700;
      font-size: 1.7rem;
      letter-spacing: -0.01em;
      color: var(--primary);
    }

    .section-header a {
      color: var(--accent);
      font-weight: 600;
      font-size: 0.9rem;
      text-decoration: none;
      display: flex;
      align-items: center;
      gap: 0.3rem;
      transition: var(--transition);
    }

    .section-header a:hover {
      gap: 0.5rem;
    }

    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(190px, 1fr));
      gap: 1.25rem;
    }

    /* ---- product card (friendly design) ---- */
    .product-card {
      background: var(--bg-card);
      border-radius: var(--radius-md);
      padding: 1rem 1rem 1.1rem;
      border: 1px solid var(--border-light);
      box-shadow: var(--shadow-sm);
      transition: var(--transition);
      display: flex;
      flex-direction: column;
      position: relative;
      cursor: default;
    }

    .product-card:hover {
      box-shadow: var(--shadow-md);
      border-color: #d9e2ec;
      transform: translateY(-3px);
    }

    .product-img {
      background: #f0f4f9;
      border-radius: var(--radius-sm);
      height: 150px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 2.8rem;
      color: var(--primary-light);
      margin-bottom: 0.9rem;
      transition: var(--transition);
      position: relative;
      overflow: hidden;
    }

    .product-card:hover .product-img {
      background: var(--accent-soft);
      color: var(--accent);
    }

    .product-tag {
      position: absolute;
      top: 10px;
      left: 10px;
      background: white;
      padding: 0.2rem 0.7rem;
      border-radius: 40px;
      font-size: 0.65rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.03em;
      color: var(--accent);
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
      border: 1px solid rgba(224, 122, 95, 0.2);
    }

    .product-title {
      font-weight: 600;
      font-size: 0.95rem;
      color: var(--primary);
      margin-bottom: 0.3rem;
      line-height: 1.3;
    }

    .product-price {
      font-weight: 700;
      font-size: 1.1rem;
      color: var(--primary);
      margin: 0.4rem 0 0.6rem;
      display: flex;
      align-items: center;
      gap: 0.4rem;
    }

    .product-price small {
      font-weight: 400;
      font-size: 0.75rem;
      color: var(--text-light);
      text-decoration: line-through;
    }

    .add-btn {
      background: white;
      border: 1px solid var(--border-light);
      border-radius: 40px;
      padding: 0.55rem 0.9rem;
      font-weight: 600;
      font-size: 0.8rem;
      color: var(--primary);
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 0.4rem;
      transition: var(--transition);
      width: 100%;
      margin-top: auto;
    }

    .add-btn i {
      font-size: 0.8rem;
    }

    .add-btn:hover {
      background: var(--primary);
      border-color: var(--primary);
      color: white;
    }

    .add-btn:hover i {
      color: white;
    }

    /* ---- CART SIDEBAR (friendly & clear) ---- */
    .cart-sidebar {
      background: var(--bg-card);
      border-radius: var(--radius-md);
      padding: 1.5rem 1.25rem;
      box-shadow: var(--shadow-sm);
      border: 1px solid var(--border-light);
      position: sticky;
      top: 1.5rem;
      transition: var(--transition);
    }

    .cart-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 1.25rem;
      padding-bottom: 0.75rem;
      border-bottom: 2px dashed var(--border-light);
    }

    .cart-header h3 {
      font-weight: 700;
      font-size: 1.25rem;
      color: var(--primary);
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .cart-header h3 i {
      color: var(--accent);
      font-size: 1.1rem;
    }

    .clear-cart {
      color: var(--text-light);
      font-size: 0.75rem;
      font-weight: 500;
      padding: 0.3rem 0.6rem;
      border-radius: 30px;
      background: #f1f4f8;
      transition: var(--transition);
    }

    .clear-cart:hover {
      background: #e6ecf3;
      color: var(--primary);
    }

    .cart-items {
      max-height: 360px;
      overflow-y: auto;
      margin-bottom: 1rem;
      padding-right: 4px;
      scrollbar-width: thin;
    }

    .cart-items::-webkit-scrollbar {
      width: 5px;
    }

    .cart-items::-webkit-scrollbar-track {
      background: #f0f4f9;
      border-radius: 10px;
    }

    .cart-items::-webkit-scrollbar-thumb {
      background: #cbd5e1;
      border-radius: 10px;
    }

    .cart-item {
      display: flex;
      align-items: center;
      gap: 0.75rem;
      padding: 0.75rem 0;
      border-bottom: 1px solid #edf2f7;
    }

    .cart-item:last-child {
      border-bottom: none;
    }

    .cart-item-icon {
      background: #f0f4f9;
      width: 44px;
      height: 44px;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.5rem;
      color: var(--primary-light);
      flex-shrink: 0;
    }

    .cart-item-info {
      flex: 1;
    }

    .cart-item-title {
      font-weight: 600;
      font-size: 0.85rem;
      color: var(--primary);
      margin-bottom: 0.1rem;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
      max-width: 140px;
    }

    .cart-item-price {
      font-weight: 700;
      font-size: 0.9rem;
      color: var(--accent);
    }

    .cart-item-qty {
      display: flex;
      align-items: center;
      gap: 0.3rem;
      background: #f8fafc;
      border-radius: 30px;
      padding: 0.1rem 0.2rem;
      border: 1px solid var(--border-light);
    }

    .qty-btn {
      width: 24px;
      height: 24px;
      border-radius: 50%;
      background: white;
      border: 1px solid var(--border-light);
      font-size: 0.8rem;
      font-weight: 700;
      color: var(--primary);
      display: flex;
      align-items: center;
      justify-content: center;
      transition: var(--transition);
    }

    .qty-btn:hover {
      background: var(--accent);
      border-color: var(--accent);
      color: white;
    }

    .cart-item-qty span {
      font-size: 0.8rem;
      font-weight: 600;
      min-width: 20px;
      text-align: center;
      color: var(--primary);
    }

    .remove-item {
      color: #b0c0d0;
      font-size: 0.9rem;
      padding: 0.2rem;
      transition: var(--transition);
    }

    .remove-item:hover {
      color: #e07a5f;
      transform: scale(1.1);
    }

    .cart-empty {
      text-align: center;
      padding: 2rem 1rem;
      color: var(--text-light);
      font-size: 0.9rem;
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 0.5rem;
    }

    .cart-empty i {
      font-size: 2rem;
      color: #cbd5e1;
    }

    .cart-summary {
      border-top: 2px dashed var(--border-light);
      padding-top: 1rem;
      margin-top: 0.5rem;
    }

    .summary-row {
      display: flex;
      justify-content: space-between;
      font-size: 0.9rem;
      margin-bottom: 0.5rem;
      color: var(--text-light);
    }

    .summary-row.total {
      font-weight: 700;
      font-size: 1.15rem;
      color: var(--primary);
      margin: 0.75rem 0 1rem;
    }

    .checkout-btn {
      background: var(--accent);
      color: white;
      width: 100%;
      padding: 0.9rem;
      border-radius: 50px;
      font-weight: 700;
      font-size: 0.95rem;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 0.6rem;
      transition: var(--transition);
      box-shadow: 0 8px 18px -6px rgba(224, 122, 95, 0.4);
      border: none;
    }

    .checkout-btn:hover {
      background: #c9694f;
      transform: scale(1.01);
      box-shadow: 0 10px 22px -6px rgba(224, 122, 95, 0.5);
    }

    /* ========== FOOTER (simple friendly) ========== */
    .app-footer {
      margin-top: 3.5rem;
      padding: 1.5rem 0 0.5rem;
      border-top: 1px solid var(--border-light);
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      align-items: center;
      color: var(--text-light);
      font-size: 0.85rem;
    }

    .footer-links {
      display: flex;
      gap: 1.5rem;
    }

    .footer-links a {
      color: var(--text-light);
      text-decoration: none;
      transition: var(--transition);
    }

    .footer-links a:hover {
      color: var(--accent);
    }

    /* ========== RESPONSIVE ========== */
    @media (max-width: 880px) {
      .shop-layout {
        grid-template-columns: 1fr;
      }

      .cart-sidebar {
        position: static;
      }

      .app-header {
        border-radius: 32px;
        padding: 0.9rem 1.2rem;
      }

      .search-bar {
        min-width: 180px;
        order: 3;
        width: 100%;
        margin-top: 0.5rem;
      }

      .header-actions {
        margin-left: auto;
      }

      body {
        padding: 1rem 0.75rem;
      }
    }

    @media (max-width: 520px) {
      .product-grid {
        grid-template-columns: 1fr 1fr;
        gap: 0.9rem;
      }

      .product-img {
        height: 120px;
        font-size: 2.2rem;
      }

      .section-header h2 {
        font-size: 1.4rem;
      }

      .logo-text {
        font-size: 1.2rem;
      }

      .cart-item-title {
        max-width: 100px;
      }
    }

    /* subtle animations */
    @keyframes gentlePop {
      0% { transform: scale(1); }
      50% { transform: scale(1.02); }
      100% { transform: scale(1); }
    }

    .cart-count.pulse {
      animation: gentlePop 0.3s ease;
    }
  </style>
</head>
<body>
  <div class="container">
    <!-- ========== HEADER ========== -->
    <header class="app-header">
      <div class="logo-area">
        <div class="logo-icon">
          <i class="fas fa-bag-shopping"></i>
        </div>
        <div class="logo-text">Nexus<span>Shop</span></div>
      </div>

      <div class="search-bar">
        <i class="fas fa-search"></i>
        <input type="text" placeholder="Search products…" id="searchInput" aria-label="Search products">
      </div>

      <div class="header-actions">
        <button class="icon-btn" aria-label="Wishlist">
          <i class="far fa-heart"></i>
        </button>
        <button class="icon-btn" aria-label="Cart" id="cartIconBtn">
          <i class="fas fa-cart-shopping"></i>
          <span class="cart-count" id="cartCountBadge">3</span>
        </button>
      </div>
    </header>

    <!-- ========== MAIN LAYOUT ========== -->
    <div class="shop-layout">
      <!-- ----- PRODUCT GRID ----- -->
      <section class="product-section">
        <div class="section-header">
          <h2>Popular picks <span class="badge"><i class="fas fa-star"></i> 24 items</span></h2>
          <a href="#">View all <i class="fas fa-arrow-right"></i></a>
        </div>

        <div class="product-grid" id="productGrid">
          <!-- product cards will be injected by JS -->
        </div>
      </section>

      <!-- ----- CART SIDEBAR ----- -->
      <aside class="cart-sidebar" id="cartSidebar">
        <div class="cart-header">
          <h3><i class="fas fa-bag-shopping"></i> Your cart</h3>
          <button class="clear-cart" id="clearCartBtn" aria-label="Clear cart">
            <i class="fas fa-trash-can"></i> Clear
          </button>
        </div>

        <div class="cart-items" id="cartItemsContainer">
          <!-- cart items injected by JS -->
        </div>

        <div class="cart-summary">
          <div class="summary-row">
            <span>Subtotal</span>
            <span id="subtotalDisplay">$0.00</span>
          </div>
          <div class="summary-row">
            <span>Shipping</span>
            <span id="shippingDisplay">$4.99</span>
          </div>
          <div class="summary-row total">
            <span>Total</span>
            <span id="totalDisplay">$0.00</span>
          </div>
          <button class="checkout-btn" id="checkoutBtn">
            <i class="fas fa-lock"></i> Secure checkout
          </button>
        </div>
      </aside>
    </div>

    <!-- ========== FOOTER ========== -->
    <footer class="app-footer">
      <div>© 2025 NexusShop · friendly shopping</div>
      <div class="footer-links">
        <a href="#">Help</a>
        <a href="#">Returns</a>
        <a href="#">Privacy</a>
      </div>
    </footer>
  </div>

  <script>
    (function() {
      // ---------- PRODUCT DATA (friendly, descriptive) ----------
      const products = [
        { id: 1, name: 'Wireless Headphones', price: 79.99, oldPrice: 99.99, icon: 'fa-headphones', tag: 'best seller' },
        { id: 2, name: 'Minimal Backpack', price: 49.99, oldPrice: null, icon: 'fa-bag-shopping', tag: 'new' },
        { id: 3, name: 'Smart Watch', price: 199.99, oldPrice: 249.99, icon: 'fa-clock', tag: 'sale' },
        { id: 4, name: 'Ceramic Mug', price: 14.99, oldPrice: null, icon: 'fa-mug-hot', tag: null },
        { id: 5, name: 'Desk Lamp', price: 34.99, oldPrice: 42.99, icon: 'fa-lightbulb', tag: 'eco' },
        { id: 6, name: 'Running Shoes', price: 89.99, oldPrice: null, icon: 'fa-shoe-prints', tag: 'popular' },
        { id: 7, name: 'Phone Case', price: 19.99, oldPrice: 29.99, icon: 'fa-mobile-screen', tag: 'sale' },
        { id: 8, name: 'Sunglasses', price: 59.99, oldPrice: null, icon: 'fa-sun', tag: null },
      ];

      // ---------- CART STATE (initial 3 items for demo) ----------
      let cart = [
        { id: 1, name: 'Wireless Headphones', price: 79.99, icon: 'fa-headphones', qty: 1 },
        { id: 3, name: 'Smart Watch', price: 199.99, icon: 'fa-clock', qty: 1 },
        { id: 4, name: 'Ceramic Mug', price: 14.99, icon: 'fa-mug-hot', qty: 1 },
      ];

      // DOM elements
      const productGrid = document.getElementById('productGrid');
      const cartItemsContainer = document.getElementById('cartItemsContainer');
      const cartCountBadge = document.getElementById('cartCountBadge');
      const subtotalDisplay = document.getElementById('subtotalDisplay');
      const shippingDisplay = document.getElementById('shippingDisplay');
      const totalDisplay = document.getElementById('totalDisplay');
      const clearCartBtn = document.getElementById('clearCartBtn');
      const checkoutBtn = document.getElementById('checkoutBtn');
      const searchInput = document.getElementById('searchInput');
      const cartIconBtn = document.getElementById('cartIconBtn');

      // Helper: format currency
      const formatMoney = (value) => `$${value.toFixed(2)}`;

      // ---------- RENDER PRODUCTS (filtered by search) ----------
      function renderProducts(filterText = '') {
        const query = filterText.trim().toLowerCase();
        const filtered = query
          ? products.filter(p => p.name.toLowerCase().includes(query))
          : products;

        if (filtered.length === 0) {
          productGrid.innerHTML = `
            <div style="grid-column: 1/-1; text-align: center; padding: 2.5rem; color: var(--text-light);">
              <i class="fas fa-search" style="font-size: 2rem; opacity: 0.5; margin-bottom: 0.8rem; display: block;"></i>
              No products match “${filterText}”. Try something else.
            </div>
          `;
          return;
        }

        productGrid.innerHTML = filtered.map(p => {
          const hasOld = p.oldPrice != null;
          return `
            <div class="product-card" data-product-id="${p.id}">
              <div class="product-img">
                ${p.tag ? `<span class="product-tag">${p.tag}</span>` : ''}
                <i class="fas ${p.icon}"></i>
              </div>
              <div class="product-title">${p.name}</div>
              <div class="product-price">
                ${formatMoney(p.price)}
                ${hasOld ? `<small>${formatMoney(p.oldPrice)}</small>` : ''}
              </div>
              <button class="add-btn" data-product-id="${p.id}" aria-label="Add ${p.name} to cart">
                <i class="fas fa-plus"></i> Add to cart
              </button>
            </div>
          `;
        }).join('');
      }

      // ---------- RENDER CART ----------
      function renderCart() {
        // Update count badge
        const totalItems = cart.reduce((sum, item) => sum + item.qty, 0);
        cartCountBadge.textContent = totalItems;
        if (totalItems === 0) {
          cartCountBadge.style.display = 'none';
        } else {
          cartCountBadge.style.display = 'flex';
        }
        // pulse animation on change
        cartCountBadge.classList.add('pulse');
        setTimeout(() => cartCountBadge.classList.remove('pulse'), 300);

        // Render items
        if (cart.length === 0) {
          cartItemsContainer.innerHTML = `
            <div class="cart-empty">
              <i class="fas fa-basket-shopping"></i>
              <span>Your cart is empty</span>
              <span style="font-size: 0.75rem;">Add something you like ✨</span>
            </div>
          `;
        } else {
          cartItemsContainer.innerHTML = cart.map(item => `
            <div class="cart-item" data-cart-id="${item.id}">
              <div class="cart-item-icon">
                <i class="fas ${item.icon}"></i>
              </div>
              <div class="cart-item-info">
                <div class="cart-item-title">${item.name}</div>
                <div class="cart-item-price">${formatMoney(item.price)}</div>
              </div>
              <div class="cart-item-qty">
                <button class="qty-btn" data-cart-action="decrease" data-id="${item.id}" aria-label="Decrease quantity">−</button>
                <span>${item.qty}</span>
                <button class="qty-btn" data-cart-action="increase" data-id="${item.id}" aria-label="Increase quantity">+</button>
              </div>
              <button class="remove-item" data-cart-action="remove" data-id="${item.id}" aria-label="Remove item">
                <i class="fas fa-xmark"></i>
              </button>
            </div>
          `).join('');
        }

        // Update totals
        const subtotal = cart.reduce((sum, item) => sum + (item.price * item.qty), 0);
        const shipping = subtotal > 0 ? 4.99 : 0;   // free shipping when empty? actually empty cart shipping zero
        const total = subtotal + shipping;

        subtotalDisplay.textContent = formatMoney(subtotal);
        shippingDisplay.textContent = shipping === 0 ? 'Free' : formatMoney(shipping);
        totalDisplay.textContent = formatMoney(total);
      }

      // ---------- ADD TO CART (from product grid) ----------
      function addToCart(productId) {
        const product = products.find(p => p.id === productId);
        if (!product) return;

        const existing = cart.find(item => item.id === productId);
        if (existing) {
          existing.qty += 1;
        } else {
          cart.push({
            id: product.id,
            name: product.name,
            price: product.price,
            icon: product.icon,
            qty: 1,
          });
        }
        renderCart();
      }

      // ---------- UPDATE CART QUANTITY / REMOVE ----------
      function handleCartAction(e) {
        const target = e.target.closest('[data-cart-action]');
        if (!target) return;

        const action = target.dataset.cartAction;
        const id = Number(target.dataset.id);
        const itemIndex = cart.findIndex(item => item.id === id);
        if (itemIndex === -1) return;

        if (action === 'increase') {
          cart[itemIndex].qty += 1;
        } else if (action === 'decrease') {
          cart[itemIndex].qty -= 1;
          if (cart[itemIndex].qty <= 0) {
            cart.splice(itemIndex, 1);
          }
        } else if (action === 'remove') {
          cart.splice(itemIndex, 1);
        }

        renderCart();
      }

      // ---------- CLEAR CART ----------
      function clearCart() {
        if (cart.length === 0) return;
        if (confirm('Remove all items from your cart?')) {
          cart = [];
          renderCart();
        }
      }

      // ---------- CHECKOUT (friendly alert) ----------
      function handleCheckout() {
        if (cart.length === 0) {
          alert('🛒 Your cart is empty — add something first!');
          return;
        }
        const totalItems = cart.reduce((sum, i) => sum + i.qty, 0);
        alert(`✨ Thanks for shopping! You have ${totalItems} item${totalItems > 1 ? 's' : ''} in your cart. This is a demo checkout.`);
      }

      // ---------- SEARCH FILTER ----------
      function filterProducts() {
        const query = searchInput.value;
        renderProducts(query);
      }

      // ---------- INITIAL RENDER & EVENT LISTENERS ----------
      function init() {
        renderProducts();
        renderCart();

        // Product grid: add to cart (delegation)
        productGrid.addEventListener('click', (e) => {
          const addBtn = e.target.closest('.add-btn');
          if (!addBtn) return;
          const productId = Number(addBtn.dataset.productId);
          addToCart(productId);
        });

        // Cart actions: increase, decrease, remove (delegation)
        cartItemsContainer.addEventListener('click', handleCartAction);

        // Clear cart
        clearCartBtn.addEventListener('click', clearCart);

        // Checkout
        checkoutBtn.addEventListener('click', handleCheckout);

        // Search
        searchInput.addEventListener('input', filterProducts);

        // Cart icon (scroll to sidebar)
        cartIconBtn.addEventListener('click', () => {
          document.getElementById('cartSidebar').scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        });
      }

      init();
    })();
  </script>
</body>
</html>
