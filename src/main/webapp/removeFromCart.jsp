<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
    request.setCharacterEncoding("UTF-8");

    @SuppressWarnings("unchecked")
    List<Map<String,String>> cart = (List<Map<String,String>>) session.getAttribute("cart");
    if (cart == null) cart = new ArrayList<>();

    // 1) index ile kaldırma (önerilen)
    String idxParam = request.getParameter("index");

    // 2) id ile kaldırma (opsiyonel – isterseniz formdan id gönderebilirsiniz)
    String idParam  = request.getParameter("id");

    try {
        if (idxParam != null) {
            int idx = Integer.parseInt(idxParam);
            if (idx >= 0 && idx < cart.size()) {
                cart.remove(idx);
            }
        } else if (idParam != null) {
            // id ile ilk eşleşeni kaldır
            for (int i = 0; i < cart.size(); i++) {
                Map<String,String> it = cart.get(i);
                if (idParam.equals(it.get("id"))) {
                    cart.remove(i);
                    break;
                }
            }
        }
    } catch (Exception ignore) {}

    session.setAttribute("cart", cart); // badge sayısı güncellenir
    response.sendRedirect("cart.jsp");
%>
