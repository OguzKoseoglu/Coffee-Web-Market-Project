<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="EUC-KR">
<title>Session</title>
</head>
<body>
    <p><h4>----- 세션 유효 시간 변경 전 -----</h4></p>
<%
    int time = session.getMaxInactiveInterval() / 60;
    out.println("현재 유효 시간 : " + time + "분<br>");
%>

    <p><h4>----- 세션 유효 시간 변경 후 -----</h4></p>
<%
    session.setMaxInactiveInterval(60 * 60);
    time = session.getMaxInactiveInterval() / 60;

    out.println("새로운 유효 시간 : " + time + "분<br>");
%>
</body>
</html>
