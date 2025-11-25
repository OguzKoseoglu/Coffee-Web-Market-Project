<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="EUC-KR">
<title>Session</title>
</head>
<body>
<%
    String session_id = session.getId();
    long used_time = session.getLastAccessedTime();
    long start_time = session.getCreationTime();

    long now = System.currentTimeMillis();
    long used = (now - used_time) / 1000;
    long created = (now - start_time) / 1000;

    out.println("세션 아이디 : " + session_id + "<br>");
    out.println("현재 시간 : " + now + "<br>");
    out.println("마지막 접근 시간 : " + used_time + "<br>");
    out.println("세션 생성 시간 : " + start_time + "<br>");
    out.println("세션 생성 후 지난 시간 : " + created + "초<br>");
    out.println("마지막 접근 후 지난 시간 : " + used + "초<br>");
%>
</body>
</html>
