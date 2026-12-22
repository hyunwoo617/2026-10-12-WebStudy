
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>게시글 작성</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: "맑은 고딕", sans-serif;
    background: #f5f7fb;
    color: #263445;
    padding: 70px 20px;
}

/* 전체 영역 */
.board {
    width: 850px;
    max-width: 100%;
    margin: 0 auto;
    background: white;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.05);
}

/* 제목 */
.board-header {
    margin-bottom: 30px;
    border-bottom: 1px solid #e9edf2;
    padding-bottom: 22px;
}

.board-header h1 {
    font-size: 27px;
    font-weight: 700;
    color: #26354a;
    margin-bottom: 8px;
}

.board-header p {
    font-size: 13px;
    color: #929cac;
}

/* 입력 폼 */
.write-form {
    width: 100%;
}

.form-group {
    margin-bottom: 22px;
}

.form-group label {
    display: block;
    font-size: 14px;
    font-weight: bold;
    color: #49566a;
    margin-bottom: 9px;
}

.form-group input {
    width: 100%;
    height: 43px;
    padding: 0 13px;
    border: 1px solid #dfe4eb;
    border-radius: 5px;
    font-size: 14px;
    outline: none;
    transition: 0.2s;
}

.form-group input:focus,
.form-group textarea:focus {
    border-color: #3478e5;
    box-shadow: 0 0 0 3px rgba(52,120,229,0.08);
}

/* 내용 */
.form-group textarea {
    width: 100%;
    height: 280px;
    padding: 13px;
    border: 1px solid #dfe4eb;
    border-radius: 5px;
    font-family: inherit;
    font-size: 14px;
    resize: vertical;
    outline: none;
    line-height: 1.7;
}

/* 버튼 영역 */
.button-group {
    display: flex;
    justify-content: center;
    gap: 10px;
    margin-top: 30px;
    padding-top: 25px;
    border-top: 1px solid #e9edf2;
}

.button-group button {
    min-width: 110px;
    height: 42px;
    border: none;
    border-radius: 5px;
    font-size: 14px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.2s;
}

.submit-btn {
    background: #3478e5;
    color: white;
}

.submit-btn:hover {
    background: #245fc0;
}

.cancel-btn {
    background: #eef1f5;
    color: #49566a;
}

.cancel-btn:hover {
    background: #dfe4eb;
}

/* 모바일 */
@media(max-width: 600px) {

    body {
        padding: 25px 10px;
    }

    .board {
        padding: 20px 15px;
    }

    .board-header h1 {
        font-size: 23px;
    }

    .form-group textarea {
        height: 220px;
    }
}
</style>

</head>

<body>

<div class="board">

    <!-- 제목 -->
    <div class="board-header">
        <h1>게시글 작성</h1>
    </div>
    <!-- 
      <form>
      => 데이터를 모아서 한번에 전송
      => action : 어떤 파일로 전송할 지 설정
      => method : restful : 다른 프로그램과 연동
                  post : insert
                  get : select
                  delete : delete
                  put : update
                  --------------- 일반
                     post / get
                            | find,list,detail
                     | insert / update / delete
       get방식 : URL에 데이터 노출 : 보안상 
                파일명?변수=데이터
                <a> , location.href
       post방식 : 내부 네트워크를 이용해서 전송 => 데이터 노출이 없다
                 보안
                 1. <form>
                 2. ajax => GET/POST
                 3. axios.get() , axios.post()
                 4. sendRedirect() => GET
       
       태그 
        <img> , <a> , <form> , <p> , <input>
        <select> , <textarea> , <button>
        <table> <ul>
        <div> <span>
        
        => CSS : class / id / 태그명
                 후손 태그
     -->

    <!-- 글쓰기 폼 -->
    <form class="write-form" action="insert_ok.jsp" method="post">

        <!-- 작성자 -->
        <div class="form-group">
            <label>작성자</label>
            <!-- 
               name="name" : 자바로 전송할 때 구분자
               required : HTML5에서 등장 => 반드시 입력 요구될 때
                          IE(X)
               request.getParameter("name")
               => 입력된 데이터를 가지고 온다
               GET['name'] : DJango => fastApi
             -->
            <input type="text"
                   name="name"
                   placeholder="작성자 이름을 입력하세요"
                   required>
        </div>

        <!-- 비밀번호 -->
        <div class="form-group">
            <label>비밀번호</label>
            <input type="password"
                   name="pwd"
                   placeholder="비밀번호를 입력하세요"
                   required>
        </div>

        <!-- 제목 -->
        <div class="form-group">
            <label>제목</label>
            <input type="text"
                   name="subject"
                   placeholder="게시글 제목을 입력하세요"
                   required>
        </div>

        <!-- 내용 -->
        <div class="form-group">
            <label>내용</label>
            <textarea name="content"
                      placeholder="게시글 내용을 입력하세요"
                      required></textarea>
        </div>

        <!-- 버튼 -->
        <div class="button-group">

            <button type="submit" class="submit-btn">
                등록하기
            </button>

            <button type="button"
                    class="cancel-btn"
                    onclick="location.href='list.jsp'">
                취소
            </button>

        </div>

    </form>

</div>

</body>
</html>