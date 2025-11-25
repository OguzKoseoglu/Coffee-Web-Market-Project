<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
    request.setCharacterEncoding("UTF-8");

    String id    = request.getParameter("id");
    String name  = request.getParameter("name");
    String price = request.getParameter("price");

    @SuppressWarnings("unchecked")
    List<Map<String,String>> cart = (List<Map<String,String>>) session.getAttribute("cart");
    if (cart == null) {
        cart = new ArrayList<>();
        session.setAttribute("cart", cart);
    }

    // Sepete ekle
    Map<String,String> item = new HashMap<>();
    item.put("id", id);
    item.put("name", name);
    item.put("price", price);
    cart.add(item);

    // (İstersen orderConfirm için eski kopyayı tutmaya devam edebilirsin)
    session.setAttribute("oldCart", new ArrayList<>(cart));

    // ⬇️ ÖNEMLİ: Artık cart.jsp'ye GİTME!
    // Geldiği sayfaya dön (Referer yoksa products.jsp)
    String back = request.getHeader("referer");
    if (back == null || back.isEmpty()) {
        back = "products.jsp";
    }
    response.sendRedirect(back);
%>
