package com.sist.servlet;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
/*
 *   AI => 병행
 *   --------------- AI 코딩 => 회사 소스 변경 (리팩토링)
 *                   ------ 보안 처리
 *   
 * 	 Servlet
 *   1) init() : 변수 / 환경 설정
 *   ------------------------
 *      method 방식
 *        = GET : SELECT 요청 => 목록 / 상세보기
 *          doGET()
 *          => 단순한 값 전송
 *             페이지 번호 / 맛집 번호 / 검색어
 *             보안이 필요 없는 경우
 *             --- 노출 : URL => ?변수=값
 *             <a> , location.href="" , sendRedirect()
 *        = POST : INSERT 요청 => 회원가입 , 글쓰기 
 *          => 보내는 데이터가 많은 경우 / 보안 (ID,PWD)
 *             URL에 노출이 없다 / 내부 네트워크를 이용해서 전송
 *             보안을 필요로 하는 경우
 *             <form> , Ajax , axios
 *                      ------------
 *        -------------------------- 웹 개발에서는 GET/POST 주로 사용
 *          doPost()
 *        = PUT : UPDATE 요청
 *          doPut()
 *        = DELETE : DELETE 요청
 *          doDELETE()
 *        ============= Restful (다른 프로그램과 연동할 때 사용 기술)
 *   2) doGet() : method 방식
 *      doPost()
 *   ------------------------ 실제 사용자 요청을 받아서 응답하는 역할
 *   3) destory()
 *   ------------------------ 메모리 해제
 *   화면이 변경 / 새로고침 => 메모리에서 바로 해제 => 새로운 servlet 파일 생성
 */
import java.util.*;
import com.sist.dao.*;
import com.sist.vo.*;
@WebServlet("/EmpListServlet")
public class EmpListServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;


	public void init(ServletConfig config) throws ServletException {
		// TODO Auto-generated method stub
	}

	
	public void destroy() {
		// TODO Auto-generated method stub
	}
	
    // 사용자 요청 ==> 요청 처리 ==> 응답 (HTML,XML)
	// _jspService() {JSP에서 코딩한 내용을 첨부}
	/*
	 *   response : 응답객체
	 *   => HttpSetvletResponce : OutputStream
	 *   1. 서버에서 브라우저로 데이터를 전달하는 경우 사용
	 *                    ------------ HTML/XML/JSON
	 *   2. 서버가 클라이언트에게 보내는 응답 정보 관리
	 *   
	 *   response.setContentType()
	 *     서버에서 브라우저에 어떤 종류의 데이터를 보낼지 알려준다
	 *     text/html , text/xml , text/plain
	 *   response.getWriter()
	 *     브라우저로 문자 데이터를 출력할 수 있는 객체
	 *             -------- HTML을 중심으로 전송
	 *   response 안에는 사용자의 IP / PORT를 저장하고 있다
	 *                 해당 브라우저로 전송
	 *                 => TCP / Socket으로 연동
	 *   브라우저에 HTML 출력
	 *     = print()
	 *     = println()
	 *     = write()
	 *     
	 *   서블릿
	 *    = 변경시마다 컴파일을 한다
	 *    = HTML 코딩이 문자열이기 떄문에 구현이 어렵다
	 *      디자인시에 문제가 발생
	 *    = 보안이 뛰어나다
	 *    = View(HTML UI)로 사용하지 않는다
	 *    = 연결 (HTML + 자바) , 로직
	 *    ---------------------------- 보완 : JSP
	 *    JSP => HTML + 자바
	 *     => 구분 
	 *     
	 *    doGet() : Get ----
	 *                     | ===> service
	 *    doPost() : POST --
	 * 
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// default
		response.setContentType("text/html;charset=UTF-8");
		// HTML : text/html , XML : text/xml , JSON : text/plain
		// 브라우저로 전송 => IO (스트림)
		PrintWriter out=response.getWriter(); // 브라우저 연결
		
		EmpDAO dao=EmpDAO.getInstance();
		List<EmpVO> list=dao.empListData();
		out.println("<html>");
		out.println("<head>");
		out.println("<link rel=stylesheet href=css/table.css>");
		out.println("<style>");
		out.println(".table {width:800px;margin:10px auto;}");
		out.println("</style>");
		out.println("</head>");
		out.println("<body>");
		// 화면 출력
		out.println("<h1>사원 목록</h1>");
		out.println("<table class=table width=800>");
		out.println("<thead>");
		out.println("<thead>");
		out.println("<tr>");
		out.println("<th>사번</th>");
		out.println("<th>이름</th>");
		out.println("<th>직위</th>");
		out.println("<th>입사일</th>");
		out.println("<th>급여</th>");
		out.println("</tr>");
		out.println("</thead>");
		out.println("<tbody>");
		for(EmpVO vo:list) {
			out.println("<tr>");
			out.println("<td>"+vo.getEmpno()+"</td>");
			out.println("<td>"+vo.getEname()+"</td>");
			out.println("<td>"+vo.getJob()+"</td>");
			out.println("<td>"+vo.getHiredate()+"</td>");
			out.println("<td>"+vo.getSal()+"</td>");
			out.println("</tr>");
		}
		out.println("</tbody>");
		out.println("</table>");
		out.println("</body>");
		out.println("</html>");
	}

	
	/*
	 * protected void doPost(HttpServletRequest request, HttpServletResponse
	 * response) throws ServletException, IOException {
	 * 
	 * }
	 */

}
