<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.sist.dao.*,com.sist.vo.*"%>
<% 
	String no=request.getParameter("no");
	FoodDAO dao=FoodDAO.getInstance();
	FoodVO vo=dao.foodDetailData(Integer.parseInt(no));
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
</style>
</head>
<body>
  <div class="container">
    <div class="row">
      <!-- table -->
      <table class="table">
        <tr>
          <td width=30% class="text-center" rowspan="8">
            <img src="http://menupan.com<%=vo.getPoster() %>"
            style="width:270px; heigt: 350px;"
            >
          </td>
          <td colspan="2">
            <h3>
	            <%=vo.getName() %>&nbsp;
	            <span style="color:orange;"><%=vo.getScore() %></span>
	        </h3>
          </td>
        </tr>
        <tr>
          <th width=10% class="text-center">주소</th>
          <td width=60%><%=vo.getAddress() %></td>
        </tr>
        <tr>
          <th width=10% class="text-center">전화</th>
          <td width=60%><%=vo.getPhone() %></td>
        </tr>
        <tr>
          <th width=10% class="text-center">음식종류</th>
          <td width=60%><%=vo.getType() %></td>
        </tr>
        <tr>
          <th width=10% class="text-center">가격대</th>
          <td width=60%><%=vo.getPrice() %></td>
        </tr>
        <tr>
          <th width=10% class="text-center">주차</th>
          <td width=60%><%=vo.getParking() %></td>
        </tr>
        <tr>
          <th width=10% class="text-center">영업시간</th>
          <td width=60%><%=vo.getTime() %></td>
        </tr>
        <tr>
          <th width=10% class="text-center">테마</th>
          <td width=60%><%=vo.getTheme() %></td>
        </tr>
      </table>
      <table class="table">
        <tr>
          <td><%=vo.getContent() %></td>
        </tr>
        <tr>
          <td class="text-right">
            <button class="btn-sm btn-success"
            onclick="javascript:history.back()"
            >목록</button>
          </td>
        </tr>
      </table>
      <table class="table">
        <tr>
          <td>
            <div id="map" style="width:100%;height:350px;"></div>
          </td>
        </tr>
      </table>
      <script type="text/javascript" src="//dapi.kakao.com/v2/maps/sdk.js?appkey=8cdfd99131c88e07d901a6f1e9c33ecb&libraries=services"></script>
		<script>
		var mapContainer = document.getElementById('map'), // 지도를 표시할 div 
		    mapOption = {
		        center: new kakao.maps.LatLng(33.450701, 126.570667), // 지도의 중심좌표
		        level: 3 // 지도의 확대 레벨
		    };  
		
		// 지도를 생성합니다    
		var map = new kakao.maps.Map(mapContainer, mapOption); 
		
		// 주소-좌표 변환 객체를 생성합니다
		var geocoder = new kakao.maps.services.Geocoder();
		
		// 주소로 좌표를 검색합니다
		geocoder.addressSearch('<%=vo.getAddress()%>', function(result, status) {
		
		    // 정상적으로 검색이 완료됐으면 
		     if (status === kakao.maps.services.Status.OK) {
		
		        var coords = new kakao.maps.LatLng(result[0].y, result[0].x);
		
		        // 결과값으로 받은 위치를 마커로 표시합니다
		        var marker = new kakao.maps.Marker({
		            map: map,
		            position: coords
		        });
		
		        // 인포윈도우로 장소에 대한 설명을 표시합니다
		        var infowindow = new kakao.maps.InfoWindow({
		            content: '<div style="width:150px;text-align:center;padding:6px 0;"><%=vo.getName() %></div>'
		        });
		        infowindow.open(map, marker);
		
		        // 지도의 중심을 결과값으로 받은 위치로 이동시킵니다
		        map.setCenter(coords);
		    } 
		});    
		</script>
    </div>
  </div>
</body>
</html>