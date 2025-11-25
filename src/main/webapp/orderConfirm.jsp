<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
    // Sepeti oku
    @SuppressWarnings("unchecked")
    List<Map<String,String>> cart = (List<Map<String,String>>) session.getAttribute("cart");
    if (cart == null) cart = new ArrayList<>();

    boolean isEmpty = cart.isEmpty();

    // Toplam (boş değilse)
    int total = 0;
    if (!isEmpty) {
        for (Map<String,String> it : cart) {
            try { total += Integer.parseInt(it.get("price")); } catch (Exception ignore) {}
        }
    }

    // Admin durumu (hotbar için)
    Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
    if (isAdmin == null) isAdmin = false;

    // Sipariş no (boş değilse)
    String orderNo = !isEmpty ? String.valueOf(System.currentTimeMillis() % 1000000) : null;

    // Kayan sepet rozeti (sipariş sonrası 0 olacak)
    int cartCount = cart.size();

    // Sipariş kaydı (boş değilse)
    if (!isEmpty) {
        synchronized(application) {
            @SuppressWarnings("unchecked")
            List<Map<String, Object>> orders =
                (List<Map<String, Object>>) application.getAttribute("orders");
            if (orders == null) orders = new ArrayList<>();

            Map<String, Object> rec = new HashMap<>();
            rec.put("orderNo", orderNo);
            rec.put("total", total);
            rec.put("createdAt", System.currentTimeMillis());
            rec.put("items", new ArrayList<>(cart)); // kopya koy

            // En yeni başa
            orders.add(0, rec);
            application.setAttribute("orders", orders);
        }

        // Sipariş verildi → sepeti sıfırla ve badge'i 0 yap
        session.removeAttribute("cart");
        cartCount = 0;
    }
%>
<!doctype html>
<html lang="ko" data-theme="light">
<head>
  <meta charset="utf-8">
  <title><%= isEmpty ? "주문 불가" : "주문 완료" %> - Cafe Web Market</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="stylesheet" href="assets/css/app.css">
  <style>
    .confirm-wrap{max-width:1100px;margin:0 auto;padding:32px 16px 80px;}
    .confirm-card{
      background:var(--paper);border:1px solid color-mix(in oklab,var(--ink) 8%,transparent);
      border-radius:22px;box-shadow:var(--card-shadow);padding:22px;text-align:center;
    }
    .confirm-title{font-size:32px;font-weight:900;margin:0 0 8px;}
    .confirm-text{color:var(--muted);margin:4px 0 14px;}
    .confirm-actions{display:flex;gap:12px;align-items:center;flex-wrap:wrap;margin-top:12px;justify-content:center;}
    .btn--lg{padding:12px 18px;border-radius:14px;font-weight:700;}
    .xbox{
      width:88px;height:88px;border-radius:18px;
      border:1px solid color-mix(in oklab, var(--ink) 18%, transparent);
      display:grid;place-items:center;font-size:48px;font-weight:900;
      color:#b30000;background: color-mix(in oklab, #b30000 10%, var(--paper));
      box-shadow:var(--card-shadow);margin:0 auto 12px;
    }
  </style>
</head>
<body>

  <!-- Hotbar -->
  <header class="hotbar">
    <div class="hotbar__inner">
      <a href="products.jsp" class="brand" aria-label="Cafe Web Market 홈">
        <span class="brand__logo">☕</span>
        <span class="brand__text">Cafe Web Market</span>
      </a>
      <nav class="nav">
        <a class="nav__link" href="products.jsp">Products</a>
        <% if (isAdmin) { %>
          <a class="nav__link" href="adminDashboard.jsp">Admin Panel</a>
          <a class="nav__link" href="adminLogout.jsp">Logout</a>
        <% } else { %>
          <a class="nav__link" href="adminLogin.jsp">Admin Login</a>
        <% } %>
        <button id="themeToggle" class="toggle" type="button" aria-label="Toggle theme">
          <span id="themeIcon" class="toggle__icon">🌙</span>
        </button>
      </nav>
    </div>
  </header>

  <!-- Hero -->
  <section class="hero hero--compact">
    <div class="hero__inner">
      <h1 class="hero__title"><%= isEmpty ? "주문 불가" : "주문이 완료되었습니다!" %></h1>
      <% if (!isEmpty) { %>
        <p class="muted" style="margin:6px 0 0;">
          주문번호 <strong>#<%= orderNo %></strong> / 총액 <strong><%= total %>원</strong>
        </p>
      <% } %>
    </div>
  </section>

  <!-- İçerik -->
  <main class="confirm-wrap">
    <div class="confirm-card">
      <% if (isEmpty) { %>
        <div class="xbox">×</div>
        <h2 class="confirm-title">장바구니가 비어 있습니다</h2>
        <p class="confirm-text">상품이 없으면 주문할 수 없습니다.</p>
        <div class="confirm-actions">
          <a href="products.jsp" class="btn btn--primary btn--lg">메뉴로 이동</a>
          <a href="cart.jsp" class="btn btn--ghost btn--lg">장바구니 보기</a>
        </div>
      <% } else { %>
        <p class="confirm-text">주문이 접수되었습니다. 이용해 주셔서 감사합니다!</p>
        <div class="confirm-actions">
          <a href="products.jsp" class="btn btn--lg">새 주문하기</a>
          <a href="adminDashboard.jsp" class="btn btn--ghost btn--lg">관리자 패널</a>
        </div>
      <% } %>
    </div>
  </main>

  <!-- Sağ altta yüzen sepet butonu -->
  <a class="fab" href="cart.jsp" aria-label="장바구니">
    <svg width="26" height="26" viewBox="0 0 24 24" fill="none" aria-hidden="true">
      <path d="M6 6h15l-1.5 8.5a2 2 0 0 1-2 1.7H9.2a2 2 0 0 1-2-1.6L5 3H2" stroke="white" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
      <circle cx="10" cy="21" r="1.5" fill="white"/>
      <circle cx="18" cy="21" r="1.5" fill="white"/>
    </svg>
    <% if (cartCount > 0) { %>
      <span class="fab__badge"><%= cartCount %></span>
    <% } %>
  </a>

  <script src="assets/js/app.js"></script>
</body>
</html>
