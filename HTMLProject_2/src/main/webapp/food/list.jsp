<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.sist.dao.*,com.sist.vo.*"%>
<%
	// page 받기 => String getParameter()
	/*
		1. request : 사용자 요청값
		2. response : 응답 => 브라우저에 HTML을 보내준다
		
	http://localhost:8080/HTMLProject_2/food/list.jsp?page=6
	==> 서버와 통신하는 영역 (주소창에서만 값을 전송할 수 있다)
	*/
	String strPage=request.getParameter("page");
	if(strPage==null)
		strPage="1";
	int curpage=Integer.parseInt(strPage);
	FoodDAO dao=FoodDAO.getInstance();
	List<FoodVO> list=dao.foodListData(curpage);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
<style type="text/css">
.container {
  margin-top: 50px;
}
.row {
  margin: 0px auto;
  width: 960px;
}
p {
	overflow: hidden;
	white-space: nowrap;
	text-overflow: ellipsis;
}
</style>
</head>
<body>
  <div class="container">
    <div class="row">
      <%
      	for(FoodVO vo:list) {
      %>
		   <div class="col-md-3">
		    <div class="thumbnail">
		      <a href="detail.jsp?no=<%=vo.getNo()%>">
		        <img src="http://menupan.com<%=vo.getPoster() %>" alt="Lights" style="width:245px;height: 200px">
		        <div class="caption">
		          <p><%=vo.getName() %></p>
		        </div>
		      </a>
		    </div>
		  </div>
	  <%
      	}
	  %>
    </div>
  </div>
</body>
</html>