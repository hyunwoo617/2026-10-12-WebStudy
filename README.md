# 2026-10-12-WebStudy
## 1일차 | 2026.12.17 (목) | 인터넷과 웹 / HTML 기본 태그 / 목록과 테이블 / JSP 맛집 목록·상세보기

<details>
<summary><b>인터넷과 웹 (html_1.html)</b></summary>

<br>

| 구분 | 내용 |
|---|---|
| 인터넷 | 전 세계의 컴퓨터를 연결하는 통신망. TCP/IP 기반이라 신뢰성이 높다 |
| 웹 (WWW) | 인터넷 위에서 동작하는 정보 서비스. HyperLink로 화면을 이동한다 |
| IP 주소 | 네트워크 장치의 구분자 (고정 / 유동) |
| DNS | 도메인 이름을 IP 주소로 바꾼다 |
| HTTP / HTTPS / FTP | 데이터를 주고받는 규칙 |

- HTML은 뼈대, CSS는 디자인, JavaScript는 동작을 맡는다.
- 웹 표준은 브라우저(크롬, 엣지, 파이어폭스, 사파리, 오페라)가 함께 지키는 기술과 문법 규칙이다. HTML, CSS는 사용자 정의가 없다.
- HTML은 `<태그 속성="값">내용</태그>` 형태의 마크업 언어다.

</details>

<details>
<summary><b>block과 inline / 글자 태그 (html_2 ~ html_6)</b></summary>

<br>

| 종류 | 출력 방식 | 태그 |
|---|---|---|
| block | 한 줄 전체를 차지한다 (`println`) | `h1~h6`, `p`, `pre`, `hr`, `ul`, `ol`, `dl`, `table` |
| inline | 내용 크기만큼만 차지한다 (`print`) | `a`, `b`, `strong`, `sup`, `del`, `img`, `input` |

| 태그 | 쓰임 |
|---|---|
| `<h1>` ~ `<h6>` | 제목. `<h1>`, `<h3>`를 주로 쓴다 |
| `<br>` / `<p>` / `<hr>` | 줄바꿈 / 단락 / 가로선 |
| `<pre>` | 쓴 그대로 출력 → 상세보기, 줄거리 |
| `<b>`, `<strong>` | 굵게 / 강조 |
| `<i>`, `<em>` | 기울임 / 강조 |
| `<sup>`, `<sub>` | 위첨자(new, 특가) / 아래첨자 |
| `<del>`, `<ins>` | 취소선 / 밑줄 |
| `<mark>`, `<small>` | 형광 표시 / 작은 글씨 |
| `<blockquote>`, `<address>` | 인용 / 주소 |

```html
<del>60,000원</del>
<br><small>첫구매 할인가</small> <h3 style="display: inline">52,000원</h3>
<sup style="color:red">new</sup>
```

특수 문자는 다음과 같이 쓴다.

| 코드 | 출력 | 쓰임 |
|---|---|---|
| `&nbsp;` | 공백 | 버튼 사이 띄우기, 답변 표시 |
| `&lt;` `&gt;` | `<` `>` | 이전 / 다음 |
| `&laquo;` `&raquo;` | « » | 페이지 나누기 |
| `&amp;` | `&` | |

</details>

<details>
<summary><b>링크 / 이미지 / 동영상 (html_7 ~ html_11)</b></summary>

<br>

- `<a href="주소">`는 화면 이동 태그다. `target="_self"`가 기본이고 `_blank`는 새 창이다. GET 방식만 된다.
- `href="#a"`는 같은 페이지의 `id="a"` 위치로 이동한다. SPA에서도 쓴다.
- 밑줄은 `text-decoration: none`으로 없애고 `a:hover`로 마우스를 올렸을 때 모양을 바꾼다.

```html
<a href="http://www.naver.com" target="_blank">네이버</a>

<img src="../images/r1.jpg">                                   <!-- 폴더 안 이미지 -->
<img src="../images/r4.jpg" onerror="this.src='no-image.jpg'">  <!-- 이미지가 없을 때 대체 -->
<img src="https://recipe1.ezmember.co.kr/...jpg">              <!-- 원격 이미지 (크롤링) -->

<iframe src="http://youtube.com/embed/유튜브키" width="500" height="450"></iframe>
<iframe src="html_10.html" width="700" height="600"></iframe>   <!-- 다른 HTML 포함 -->
```

동영상은 `<embed>`, `<iframe>`으로 넣는다. 다른 HTML을 포함하는 것은 나중에 `<jsp:include>`, Thymeleaf의 `include`로 한다.

</details>

<details>
<summary><b>목록 태그 (ul / ol / dl)</b></summary>

<br>

| 태그 | 뜻 | 쓰임 |
|---|---|---|
| `<ul>` + `<li>` | 순서 없는 목록 | 메뉴, 이미지 카드 |
| `<ol>` + `<li>` | 순서 있는 목록 | 온라인 시험 |
| `<dl>` + `<dt>` `<dd>` | 제목 + 설명 | 상세보기 |

```html
<ol type="i">      <!-- i, ii, iii -->
<ol reversed>      <!-- 3, 2, 1 -->

<!-- li는 block이라 세로로 나온다. inline으로 바꾸면 가로 메뉴가 된다 -->
<li style="display: inline;">홈</li>
<li style="display: inline;">회원가입</li>
```

`<li>` 안에 `<ul>`, `<ol>`을 넣으면 중첩 목록이 된다.

</details>

<details>
<summary><b>테이블 (HTMLProject_2의 html_4, html_5)</b></summary>

<br>

| 태그 | 뜻 |
|---|---|
| `<table>` | 표 전체 |
| `<tr>` | 한 줄 |
| `<th>` / `<td>` | 제목 칸 / 데이터 칸 |
| `<thead>`, `<tbody>`, `<tfoot>` | 제목 / 내용 / 요약 |

- `colspan`은 가로 합치기, `rowspan`은 세로 합치기다.
- `<thead>`, `<tbody>`를 많이 쓴다. Vue, React에서는 안 쓰면 CSS 적용이 안 된다.
- 정렬은 `align`(left, center, right), `valign`(top, middle, bottom)이다.

```html
<tr>
  <td rowspan="2">월요일</td>
  <td>09:00</td><td>HTML</td>
</tr>
<tr>
  <td>13:00</td><td>CSS</td>   <!-- 요일 칸은 위에서 합쳐졌다 -->
</tr>
```

디자인은 `table.css`로 분리하고 `<link rel="stylesheet" href="table.css">`로 불러왔다.

</details>

<details>
<summary><b>JSP 맛집 목록 / 상세보기 (HTMLProject_2의 food)</b></summary>

<br>

브라우저(HTML)는 오라클과 직접 연동할 수 없다. 자바(JSP)가 중간에서 SQL을 보내고 결과를 HTML로 만들어 보낸다.

```
브라우저 ── 요청 ──> 자바(JSP) ── SQL ──> 오라클
브라우저 <── HTML ── 자바(JSP) <── 결과 ── 오라클
```

| 문법 | 뜻 |
|---|---|
| `<%@ page import="..." %>` | 지시자 (인코딩, import) |
| `<% %>` | 스크립트릿. 자바 코드 |
| `<%= %>` | 표현식. 화면에 출력 |

```jsp
<%
    String strPage = request.getParameter("page");   // list.jsp?page=6
    if (strPage == null) strPage = "1";
    int curpage = Integer.parseInt(strPage);
    List<FoodVO> list = FoodDAO.getInstance().foodListData(curpage);
%>
<% for (FoodVO vo : list) { %>
  <div class="col-md-3">
    <a href="detail.jsp?no=<%=vo.getNo()%>">
      <img src="http://menupan.com<%=vo.getPoster()%>" style="width:245px;height:200px">
      <p><%=vo.getName()%></p>
    </a>
  </div>
<% } %>
```

`FoodDAO`의 페이징은 `OFFSET ? ROWS FETCH NEXT ? ROWS ONLY`로 한다. 시작 위치는 `(page*12)-12`다. 상세보기는 조회수를 먼저 올리고 조회한다.

```sql
UPDATE food SET hit=hit+1 WHERE no=?;
SELECT no,name,poster,type,phone,address,score,theme,time,price,content,parking
FROM food WHERE no=?;
```

- 화면 디자인은 Bootstrap(`container`, `row`, `col-md-3`, `thumbnail`, `table`)을 썼다.
- 상세보기에는 카카오 지도 API를 넣었다. `geocoder.addressSearch()`로 주소를 좌표로 바꿔 마커를 표시한다.
- 긴 가게 이름은 `overflow: hidden; white-space: nowrap; text-overflow: ellipsis;`로 자른다.

</details>

<details>
<summary><b>실습</b></summary>

<br>

| 한 일 |
|---|
| `HTMLProject_1`의 `html_1` ~ `html_13`으로 글자, 링크, 이미지, 동영상, 목록 태그를 실습했다 |
| `HTMLProject_2`의 `html_1` ~ `html_5`로 목록과 테이블(`rowspan`, `colspan`)을 실습했다 |
| `DBUtil`, `FoodDAO`, `FoodVO`를 만들어 맛집 목록, 상세보기, 검색, Top10 메소드를 작성했다 |
| `food/list.jsp`, `food/detail.jsp`를 만들었다 |

</details>

<details>
<summary><b>더 알아볼 것</b></summary>

<br>

- `<font>`, `<marquee>`는 HTML5에서 더 이상 권장하지 않는 태그다. 색과 크기는 CSS로 바꾼다.
- `food/detail.jsp`의 `heigt: 350px`는 `height`의 오타라서 적용되지 않는다.
- `foodFindData()`는 `category`를 SQL 문자열에 그대로 이어 붙인다. 사용자 입력을 그대로 넣으면 SQL 인젝션이 생길 수 있으므로 허용할 컬럼 이름만 받아야 한다.
- `food/list.jsp`는 `?page=`를 받지만 화면에 페이지 이동 링크는 없다. `find.jsp`는 제목만 있고 내용이 비어 있다.
- DB 계정과 카카오 앱 키가 소스에 그대로 들어 있다. 저장소를 공개할 때는 노출되므로 설정 파일로 분리하는 방법을 알아봐야 한다.

</details>

<details>
<summary><b>오늘 정리</b></summary>

<br>

- HTML은 뼈대, CSS는 디자인, JavaScript는 동작이다.
- block은 한 줄 전체, inline은 내용 크기만큼 차지한다.
- 메뉴는 `ul`, 순서는 `ol`, 상세 설명은 `dl`, 데이터 목록은 `table`을 쓴다.
- `rowspan`은 세로, `colspan`은 가로 합치기다.
- JSP는 `request.getParameter()`로 값을 받고 `<%= %>`로 출력한다.

</details>

---

## 2일차 | 2026.12.18 (금) | 입력 태그 / figure / 회원가입 폼 / jQuery 테이블 검색

<details>
<summary><b>id, class, style (html_2.html)</b></summary>

<br>

모든 태그는 `style`, `id`, `class`를 가진다.

| 속성 | 뜻 | 선택할 때 |
|---|---|---|
| `id` | 중복 없는 구분자 | `#a` |
| `class` | 중복 가능한 구분자 | `.b` |
| `style` | 그 태그에만 CSS 적용 | |

크롤링에서 쓰던 `select("div.aaa")`의 `.`이 class다.

</details>

<details>
<summary><b>img 속성과 figure</b></summary>

<br>

| 속성 | 뜻 |
|---|---|
| `src` | 이미지 경로 (폴더 또는 원격) |
| `alt` | 이미지가 안 나올 때 보이는 글자 |
| `title` | 마우스를 올리면 뜨는 도움말 |
| `width`, `height` | 크기 |

```html
<figure>                      <!-- 이미지 + 설명을 한 묶음으로 → 상품 목록 -->
  <img src="https://recipe1.ezmember.co.kr/...jpg" alt="레시피">
  <figcaption>엄마의 레시피, 소고기 미역국 끓이는 법</figcaption>
</figure>
```

</details>

<details>
<summary><b>입력 태그 (html_3, html_4)</b></summary>

<br>

| 태그 | 쓰임 |
|---|---|
| `type="text"` / `"password"` | 한 줄 문자열 / 비밀번호 |
| `type="radio"` / `"checkbox"` | 하나만 선택 / 여러 개 선택 |
| `type="date"` | 달력 |
| `type="file"` | 파일 업로드 |
| `type="number"` / `"range"` | 숫자 증감 / 슬라이더 |
| `type="hidden"` | 화면에 안 보이는 값 |
| `type="button"` / `"submit"` / `"reset"` | 버튼 / 전송 / 초기화 |
| `<textarea>` | 여러 줄 입력 |
| `<select>` + `<option>` | 콤보박스. `<optgroup>`으로 묶는다 |

```html
<fieldset>
  <legend>기본 정보</legend>
  이름: <input type="text" placeholder="이름 입력">
</fieldset>

<input type="radio" name="a">동의        <!-- name이 같아야 하나만 선택된다 -->
<input type="radio" name="a">동의 안함
```

`<button>`은 `type`을 안 적으면 `submit`이다.

</details>

<details>
<summary><b>회원가입 폼 (html_5.html)</b></summary>

<br>

ID, 비밀번호, 성별, 생년월일, 이메일, 우편번호, 주소, 전화, 소개를 `<table>`로 배치했다.

```html
<form action="#" method="post">
  <label><input type="radio" name="sex" value="남자" checked>남자</label>
  <input type="date" class="input-sm">
  <input type="email" size="50" class="input-sm">
  <input type="text" size="10" class="input-sm" readonly>   <!-- 직접 입력 못 함 -->
  <input type="submit" value="가입">
</form>
```

- `<label>`로 감싸면 글자를 눌러도 선택된다.
- `readonly`는 직접 수정만 막는다. 우편번호, 주소처럼 검색으로 채울 칸에 쓴다.

</details>

<details>
<summary><b>jQuery 테이블 검색 (html_1.html)</b></summary>

<br>

사원 목록에서 이름에 검색어가 들어 있는 행만 보여준다. 서버 없이 브라우저에서 처리한다.

```javascript
$(function(){
    $('#keyword').keyup(function(){
        let k = $(this).val()
        $('#user-table > tbody > tr').hide()
        let temp = $('#user-table > tbody > tr > td:nth-child(5n+2):contains("'+k+'")')
        $(temp).parent().show()
    })
})
```

- 모든 행을 숨기고, 2번째 칸(이름)에 검색어가 있는 행만 다시 보여준다.
- 표의 데이터는 `EmpDAO.empListData()`가 `<tr><td>` 형태로 출력하는 것과 같은 모양이다.

</details>

<details>
<summary><b>실습</b></summary>

<br>

| 한 일 |
|---|
| `HTMLProject_3`의 `html_2` ~ `html_4`로 `figure`, 입력 태그, `fieldset`을 실습했다 |
| `html_5`에 회원가입 화면을 만들었다 |
| `html_1`에 jQuery 사원 이름 검색을 만들었다 |
| `EmpDAO`를 만들어 `emp` 테이블을 `<tr><td>` 형태로 콘솔에 출력했다 |

</details>

<details>
<summary><b>더 알아볼 것</b></summary>

<br>

- `html_5`의 입력창은 `sex` 라디오를 빼면 `name`이 없다. `name`이 없으면 서버에서 `request.getParameter()`로 받을 수 없다.
- `EmpDAO.empListData()`는 행을 닫을 때 `</tr>`이 아니라 `<tr>`을 출력한다.
- `<img>`의 `alt`는 "풍선 도움말"이라고 적었는데, 도움말은 `title`이고 `alt`는 대체 글자다.

</details>

<details>
<summary><b>오늘 정리</b></summary>

<br>

- `id`는 하나, `class`는 여러 태그에 쓴다.
- 이미지와 설명은 `figure` + `figcaption`으로 묶는다.
- radio는 `name`이 같아야 하나만 선택된다.
- 서버로 보낼 입력값에는 `name`이 필요하다.
- jQuery는 `$('선택자')`로 태그를 찾아 `hide()`, `show()` 한다.

</details>

---

## 3일차 | 2026.12.21 (월) | CSS 선택자

<details>
<summary><b>기본 선택자 (css_2.html)</b></summary>

<br>

| 선택자 | 고르는 것 |
|---|---|
| `*` | 전체 |
| `h3` | 모든 h3 |
| `#red` | `id="red"` (중복 없음) |
| `.red` | `class="red"` 전부 |
| `h1, h2` | 여러 선택자에 같은 스타일 |

```css
선택자 {
    속성: 값;
}
```

</details>

<details>
<summary><b>속성 선택자 (css_3.html)</b></summary>

<br>

`<a>`, `<img>`, `<input>`처럼 id, class를 잘 안 붙이는 태그를 속성으로 고른다. jQuery, Vue, React와 크롤링에서도 같은 문법을 쓴다.

| 선택자 | 뜻 | 자바로 치면 |
|---|---|---|
| `input[type="text"]` | 값이 같음 | `equals` |
| `img[src*="/recipe/"]` | 값에 포함 | `contains` |
| `a[href^="https"]` | 이 값으로 시작 | `startsWith` |
| `img[src$="jpg"]` | 이 값으로 끝남 | `endsWith` |

</details>

<details>
<summary><b>후손 / 자손 / 형제 선택자 (css_4, css_5)</b></summary>

<br>

HTML은 저장될 때 트리 형태(DOM)가 된다.

```
div
 ├ h1
 ├ p          ← 자손
 ├ p
 └ section
    └ p       ← 후손
```

| 선택자 | 뜻 | 예 |
|---|---|---|
| `A B` | A 안의 모든 B (후손) | `.box p` |
| `A > B` | A 바로 아래 B (자손) | `.box > p` |
| `A + B` | A 바로 다음 B 하나 (인접 형제) | `h1 + p` |
| `A ~ B` | A 뒤의 모든 B (일반 형제) | `h1 ~ p` |

`css_4`에서는 지니 차트 표를 만들고 jQuery로 곡명 검색을 붙였다.

</details>

<details>
<summary><b>반응 / 상태 선택자 (css_6, css_7)</b></summary>

<br>

| 선택자 | 적용되는 때 |
|---|---|
| `:hover` | 마우스를 올렸을 때 |
| `:active` | 누르고 있는 동안 |
| `:focus` | 입력창에 커서가 있을 때 |
| `:checked` | 체크박스, 라디오가 선택됐을 때 |
| `:enabled` / `:disabled` | 사용 가능 / 비활성화 |

```css
img:hover { opacity: 0.3; border: 3px solid green; }
input[type="checkbox"]:checked + span { color: #2563eb; font-weight: bold; }
button:enabled { cursor: pointer; }
```

`:checked`는 약관 동의, 상품 옵션, 관리자 페이지의 선택 삭제에 쓴다.

</details>

<details>
<summary><b>구조 선택자 (css_8 ~ css_10)</b></summary>

<br>

| 선택자 | 고르는 것 |
|---|---|
| `:first-child` / `:last-child` | 첫 번째 / 마지막 자식 |
| `:nth-child(n)` | n번째 자식 (1부터) |
| `:nth-child(odd)` / `(even)` | 홀수 / 짝수 → 게시판 줄 색상 |
| `:nth-child(3n+1)` | 1, 4, 7 ... |
| `:first-of-type`, `:nth-of-type(n)` | 같은 태그끼리 세어서 고름 |

`an+b`에서 n은 0부터 시작하고 a는 간격, b는 시작 위치다. `css_9`에서는 `first-child`, `last-child`의 `border-radius`로 양끝이 둥근 메뉴를 만들었다.

</details>

<details>
<summary><b>문자 / 링크 / 부정 선택자 (css_11 ~ css_13)</b></summary>

<br>

```css
li.new::after   { content: "NEW"; background: red; }   /* 태그 뒤에 내용 추가 */
li.new1::before { content: "NEW"; }                    /* 태그 앞에 내용 추가 */

a:link    { color: blue; }      /* 방문 전 */
a:visited { color: magenta; }   /* 방문 후 */
a:hover   { color: white; background: orange; }
a:active  { color: red; }

li:not(:nth-child(odd)) { color: red; }                /* 제외 */
.a::selection { background: blue; color: white; }      /* 드래그한 부분 */
```

</details>

<details>
<summary><b>실습</b></summary>

<br>

| 한 일 |
|---|
| `css_1`에 HTML 태그와 문서 구조를 다시 정리했다 |
| `HTMLCSSProject_1`의 `css_2` ~ `css_13`으로 선택자를 종류별로 실습했다 |
| `MusicDAO`로 `genie_music` 테이블을 `<tr><td>` 형태로 출력했다 |

</details>

<details>
<summary><b>더 알아볼 것</b></summary>

<br>

- `css_7`의 `botton:disabled`는 `button:disabled`의 오타라서 비활성화 스타일이 적용되지 않는다.
- `css_10`의 `font-weight: blod`는 `bold`의 오타다.
- `:first-child`는 "첫 번째 자식이면서 그 태그일 때"만 고른다. `:first-of-type`과 결과가 달라지는 경우를 직접 비교해 볼 것.
- 링크 선택자는 `link → visited → hover → active` 순서로 써야 모두 적용된다.

</details>

<details>
<summary><b>오늘 정리</b></summary>

<br>

- 기본 선택자는 `*`, 태그, `#id`, `.class`다.
- 속성 선택자는 `=`, `*=`, `^=`, `$=`다.
- 공백은 후손, `>`는 자손, `+`는 인접 형제, `~`는 일반 형제다.
- `:hover`, `:checked`, `:nth-child()`, `::before`, `::after`를 많이 쓴다.

</details>

---

## 4일차 | 2026.12.22 (화) | CSS 박스 속성 / JSP 게시판

<details>
<summary><b>CSS 적용 방법 (css_1.html)</b></summary>

<br>

| 방법 | 쓰는 법 | 범위 |
|---|---|---|
| 내부 CSS | `<style>` | 그 페이지 |
| 외부 CSS | `<link rel="stylesheet" href="파일.css">` | 여러 페이지 공통 |
| 인라인 CSS | `<태그 style="">` | 그 태그 하나 |

</details>

<details>
<summary><b>박스 속성 (css_2 ~ css_6)</b></summary>

<br>

바깥부터 `margin`(태그 사이 여백) → `border`(테두리) → `padding`(안쪽 여백) → 내용 순서다.

| 쓰는 법 | 위 | 오른쪽 | 아래 | 왼쪽 |
|---|---|---|---|---|
| `margin: 10px` | 10 | 10 | 10 | 10 |
| `margin: 10px 20px` | 10 | 20 | 10 | 20 |
| `margin: 10px 20px 30px` | 10 | 20 | 30 | 20 |
| `margin: 10px 20px 30px 40px` | 10 | 20 | 30 | 40 |

```css
div { width: 500px; margin: 80px auto; }        /* 가운데 정렬 */
.box { box-sizing: border-box; padding: 20px; } /* padding, border를 너비에 포함 */

border: 2px solid green;                        /* solid, dotted, dashed, double, groove, inset, outset */
border-radius: 50px 40px 20px 10px;             /* 좌상, 우상, 우하, 좌하 */
```

</details>

<details>
<summary><b>JSP 게시판 글쓰기 (board/insert.jsp, insert_ok.jsp)</b></summary>

<br>

```
insert.jsp (입력) → insert_ok.jsp (INSERT) → list.jsp (목록)
```

```html
<form class="write-form" action="insert_ok.jsp" method="post">
```

```jsp
<%
    String name = request.getParameter("name");
    String pwd = request.getParameter("pwd");
    String subject = request.getParameter("subject");
    String content = request.getParameter("content");
    BoardVO vo = new BoardVO();
    vo.setName(name);
    vo.setSubject(subject);
    vo.setContent(content);
    vo.setPwd(pwd);
    new BoardDAO().boardInsert(vo);
    response.sendRedirect("list.jsp");
%>
```

```sql
INSERT INTO board_study VALUES(
  (SELECT NVL(MAX(no)+1,1) FROM board_study), ?,?,?,?, SYSDATE, 0)
```

| method | 방식 | 쓰임 |
|---|---|---|
| GET | 주소 뒤에 값을 붙인다 | 목록, 검색, 상세보기 |
| POST | 주소에 보이지 않게 보낸다 | 글쓰기, 로그인, 회원가입 |

</details>

<details>
<summary><b>게시판 목록과 페이징 (board/list.jsp)</b></summary>

<br>

```jsp
int count = dao.boardRowCount();                  // 전체 글 수
int totalpage = (int)(Math.ceil(count/10.0));     // 총 페이지
count = count - ((curpage-1)*10);                 // 이 페이지의 첫 번호

final int BLOCK = 5;
int startPage = ((curpage-1)/BLOCK*BLOCK)+1;      // 1, 6, 11 ...
int endPage   = ((curpage-1)/BLOCK*BLOCK)+BLOCK;  // 5, 10, 15 ...
if (endPage > totalpage) endPage = totalpage;
```

```sql
SELECT no,subject,name,regdate,hit FROM board_study
ORDER BY no DESC
OFFSET ? ROWS FETCH NEXT 10 ROWS ONLY
```

화면의 번호는 DB의 `no`가 아니라 `count--`로 출력해서 글을 지워도 번호가 이어진다.

</details>

<details>
<summary><b>실습</b></summary>

<br>

| 한 일 |
|---|
| `css_1` ~ `css_7`로 `margin`, `padding`, `border`를 실습했다 |
| `selector.html`, `selector_total.html`에 선택자를 총정리했다 |
| `BoardDAO`, `BoardVO`를 만들고 `insert.jsp`, `insert_ok.jsp`, `list.jsp`를 작성했다 |

</details>

<details>
<summary><b>더 알아볼 것</b></summary>

<br>

- `list.jsp`가 `dao.boardListData(1)`을 호출해서 어떤 페이지를 눌러도 1페이지 글이 나온다. `boardListData(curpage)`여야 한다.
- `»` 링크는 `endPage < totalpage`일 때만 다음 페이지로 간다. 전체가 5페이지 이하면 눌러도 넘어가지 않는다. `curpage < totalpage`로 비교해야 한다.
- 블록 페이징(`[1][2][3]...`) 코드는 `<%-- --%>` 주석 처리되어 있다.
- 제목 링크가 `detail.jsp`를 가리키는데 `?no=`가 없고 `detail.jsp` 파일도 아직 없다.
- `insert_ok.jsp`에 `request.setCharacterEncoding("UTF-8")`이 없다. 한글이 깨지는지는 서버 설정에 따라 다를 수 있다.
- `css_1`에 `padding: 0px auto`를 가운데 정렬이라고 적었는데 `padding`에는 `auto`를 쓸 수 없다. 가운데 정렬은 `margin`이다.
- `css_7` 정리의 `태그[속성&=값]`은 `$=`가 맞다.

</details>

<details>
<summary><b>오늘 정리</b></summary>

<br>

- 여백은 위, 오른쪽, 아래, 왼쪽(시계 방향) 순서로 쓴다.
- 가운데 정렬은 `margin: 0 auto`다.
- `box-sizing: border-box`는 padding과 border를 너비에 포함한다.
- 게시판은 form → request → VO → DAO → 오라클 순서로 저장한다.
- 페이징은 `OFFSET (page-1)*10 ROWS FETCH NEXT 10 ROWS ONLY`다.

</details>

---

## 5일차 | 2026.12.23 (수) | CSS 가시 속성 / 배경 속성 / 글자 속성

<details>
<summary><b>가시 속성 (css_1, css_3)</b></summary>

<br>

| 속성 | 화면 | 공간 |
|---|---|---|
| `display: none` | 안 보임 | 제거 |
| `visibility: hidden` | 안 보임 | 유지 |
| `opacity: 0` | 투명 (0.0~1.0) | 유지 |

댓글의 수정, 삭제 버튼을 본인에게만 보여줄 때 쓴다.

```javascript
function showMenu() { document.getElementById("menu").style.display='block'; }
function hideMenu() { document.getElementById("menu").style.display='none'; }
```

</details>

<details>
<summary><b>display (css_2.html)</b></summary>

<br>

| 값 | 배치 | width, height |
|---|---|---|
| `block` | 한 줄 전체 | 지정 가능 |
| `inline` | 옆으로 | 적용 안 됨 |
| `inline-block` | 옆으로 | 지정 가능 |
| `none` | 화면에서 제거 | |

`img`, `input`, `select`, `textarea`, `iframe`은 옆으로 놓이지만 크기를 지정할 수 있다.

</details>

<details>
<summary><b>배경 속성 (css_4 ~ css_10)</b></summary>

<br>

| 속성 | 값 |
|---|---|
| `background-color` | `skyblue`, `#ffcc99`, `rgb(255,0,0)` |
| `background-image` | `url("경로")` |
| `background-repeat` | `repeat`, `repeat-x`, `repeat-y`, `no-repeat` |
| `background-size` | `auto`, `cover`, `contain`, `100% 100%` |
| `background-position` | `center`, `left top` |
| `background-attachment` | `scroll`, `fixed` |
| `background-origin` | `padding-box`(기본), `border-box`, `content-box` |
| `background-clip` | `border-box`(기본), `padding-box`, `content-box`, `text` |

- `cover`는 영역을 꽉 채우고 일부가 잘릴 수 있다. `contain`은 이미지 전체가 보인다.
- `origin`은 이미지가 시작하는 기준, `clip`은 배경이 칠해지는 범위다.

</details>

<details>
<summary><b>글자 속성 (css_11, css_12)</b></summary>

<br>

| 속성 | 뜻 |
|---|---|
| `font-family` | 글꼴 (구글 폰트는 `<link>`로 불러온다) |
| `font-size` | `px`, `em`, `rem` |
| `font-weight` / `font-style` | 굵기 / 기울임 |
| `color` | 글자색 |
| `text-align` / `vertical-align` | 가로 / 세로 정렬 |
| `text-decoration` | 밑줄, 윗줄 |
| `text-indent` | 들여쓰기 |
| `letter-spacing` / `word-spacing` | 글자 / 단어 간격 |
| `line-height` | 줄 간격 |
| `white-space` | `normal`, `nowrap`, `pre-wrap` |
| `text-overflow` | `clip`, `ellipsis` |

`em`은 부모 글자 크기, `rem`은 `html` 글자 크기의 배수다. 기본은 16px이다.

```css
.aa { width: 180px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
pre { white-space: pre-wrap; }   /* 줄바꿈을 유지하면서 자동 줄바꿈 */
```

</details>

<details>
<summary><b>레이아웃용 시맨틱 태그 (mpb_total.html)</b></summary>

<br>

| 태그 | 쓰임 |
|---|---|
| `<header>` | 로고, 검색창 |
| `<nav>` | 메뉴 |
| `<aside>` | 로그인, 공지사항, 인기 검색어 |
| `<section>` | 본문 |
| `<footer>` | 개인정보 방침, 회사 정보 |

`mpb_total.html`에는 `margin`, `padding`, `border`를 한 화면에서 비교하는 예제를 모았다.

</details>

<details>
<summary><b>실습</b></summary>

<br>

| 한 일 |
|---|
| `HTMLCSSProject_3`의 `css_1` ~ `css_3`으로 가시 속성과 메뉴 열기/닫기를 실습했다 |
| `css_4` ~ `css_10`으로 배경 속성을 실습했다 |
| `css_11` ~ `css_13`으로 글자 속성을 실습하고 정리했다 |
| `mpb_total.html`에 박스 속성을 총정리했다 |

</details>

<details>
<summary><b>더 알아볼 것</b></summary>

<br>

- `css_6`의 `background-position: left-top`은 잘못된 값이라 적용되지 않는다. 하이픈 없이 `left top`이다.
- `css_2` 정리의 "inline은 글자수만큼"처럼 inline 태그에는 `width`, `height`가 적용되지 않는 것을 화면에서 비교해 볼 것.
- `text-overflow`는 `white-space: nowrap`, `overflow: hidden`과 함께 써야 동작한다.

</details>

<details>
<summary><b>오늘 정리</b></summary>

<br>

- `display: none`은 공간까지 없애고 `visibility: hidden`은 공간을 남긴다.
- 옆으로 놓고 크기도 주려면 `inline-block`이다.
- 배너는 `background-size: cover`를 쓴다.
- 긴 글자는 `nowrap` + `hidden` + `ellipsis`로 자른다.

</details>

---

## 6일차 | 2026.12.24 (목) | CSS 위치 속성 / 유동 속성 / 화면 분할

<details>
<summary><b>position (css_2 ~ css_5)</b></summary>

<br>

| 값 | 기준 | 쓰임 |
|---|---|---|
| `static` | HTML 순서 (기본값). `top`, `left`가 안 먹는다 | |
| `relative` | 원래 자기 위치 | `absolute`의 기준 |
| `absolute` | position이 있는 가까운 부모 | 이미지 위 배지 |
| `fixed` | 브라우저 화면 | 상담 버튼, 퀵메뉴 |
| `sticky` | 스크롤하다 지정 위치에서 고정 | 상단 메뉴 |

```css
.back { position: relative; width: 300px; }                /* 부모 */
.new  { position: absolute; top: 10px; right: 10px; }      /* NEW 배지 */
.chat { position: fixed; right: 20px; bottom: 20px; }
.menu { position: sticky; top: 0px; }
```

</details>

<details>
<summary><b>float / clear (css_6 ~ css_9)</b></summary>

<br>

```css
.image  { float: left; margin-right: 20px; }   /* 글자가 옆을 채운다 */
li      { float: left; width: 200px; }         /* 세로 목록을 가로로 */
.footer { clear: both; }                       /* float 해제 */
```

뉴스, 블로그, 프로필, 상품 카드, 화면 분할에 쓴다.

</details>

<details>
<summary><b>overflow (css_10.html)</b></summary>

<br>

| 값 | 결과 |
|---|---|
| `visible` | 밖으로 넘친다 (기본값) |
| `hidden` | 자른다 |
| `scroll` | 스크롤바가 항상 있다 |
| `auto` | 넘칠 때만 생긴다 |

게시판 목록, 팝업, 채팅은 `overflow-y: auto`, 가로로 긴 표는 `overflow-x: auto`를 쓴다.

</details>

<details>
<summary><b>z-index (css_11.html)</b></summary>

<br>

- 숫자가 높을수록 위에 보인다. 팝업, 상담창에 쓴다.
- 지정하지 않으면 HTML에 나중에 쓴 태그가 위에 온다.
- `position: static`에는 적용되지 않는다.

</details>

<details>
<summary><b>맛집 예약 화면 (reserve.html)</b></summary>

<br>

```
.top     맛집 32% │ 예약일 36% │ 예약 정보 28%
.bottom  시간 65%             │ 인원 33%
```

```css
* { box-sizing: border-box; }
.top    { overflow: hidden; margin-bottom: 20px; }   /* float한 자식을 감싼다 */
.food   { width: 32%; margin-right: 2%; float: left; }
.days   { width: 36%; margin-right: 2%; float: left; }
.info   { width: 28%; float: left; }
.bottom { clear: both; }
```

너비와 margin의 합이 100%를 넘으면 마지막 칸이 아래로 내려간다.

</details>

<details>
<summary><b>실습</b></summary>

<br>

| 한 일 |
|---|
| `css_1`에 선택자와 속성을 복습했다 |
| `css_2` ~ `css_5`, `real_1`, `real_2`로 `position`을 실습했다 |
| `css_6` ~ `css_11`로 `float`, `overflow`, `z-index`를 실습했다 |
| `position_total.html`, `float_total.html`에 총정리했다 |
| `reserve.html`에 맛집 예약 화면 틀을 만들었다 |

</details>

<details>
<summary><b>더 알아볼 것</b></summary>

<br>

- `position_total.html`의 `botton: 20px`는 `bottom`의 오타라서 absolute 상자가 아래에 붙지 않는다.
- `css_7`의 `text-align: text`는 잘못된 값이라 적용되지 않는다.
- `absolute`를 쓸 때 부모에 `position: relative`가 없으면 페이지 전체가 기준이 된다.
- `reserve.html`의 각 영역은 아직 비어 있다. 목록, 달력, 예약 정보는 JSP로 채울 부분이다.

</details>

<details>
<summary><b>오늘 정리</b></summary>

<br>

- 이미지 위 글자는 부모 `relative` + 자식 `absolute`다.
- 화면 고정은 `fixed`, 스크롤 중 고정은 `sticky`다.
- `float`를 쓴 다음에는 `clear: both`, 부모에는 `overflow: hidden`을 쓴다.
- `z-index`는 숫자가 클수록 위다.

</details>

---

## 7일차 | 2026.12.28 (월) | 레이아웃 (float / flex / grid) / 반응형 웹 / JSP·서블릿 기초

<details>
<summary><b>float 레이아웃 (css_1 ~ css_7)</b></summary>

<br>

```css
.left, .center, .right { float: left; width: 300px; }   /* 가로 3단 */
.e { clear: both; }                                     /* 아래 줄 */
```

`header`, `nav`, `aside`, `section`, `footer`를 `float`로 배치했다. `css_5`는 `position: absolute`로 네 모서리에 원을 놓았다.

</details>

<details>
<summary><b>flex (css_8, css_9, css_11, css_13)</b></summary>

<br>

| 속성 | 쓰는 곳 | 뜻 |
|---|---|---|
| `display: flex` | 부모 | 자식을 가로로 배치 |
| `flex-direction: row / column` | 부모 | 가로(기본) / 세로 |
| `gap` | 부모 | 자식 사이 간격 |
| `flex: 1` | 자식 | 남은 공간 차지 |

```css
.container { display: flex; flex-direction: column; }   /* 전체는 세로 */
.content   { display: flex; flex: 1; }                  /* 가운데는 가로 */
aside      { width: 200px; }
section    { flex: 1; }
```

배치 방향이 바뀌는 곳마다 `div`로 한 번 더 묶는다. `float`, `clear`가 필요 없다.

</details>

<details>
<summary><b>grid (css_10, css_12, css_14, css_17)</b></summary>

<br>

| 속성 | 뜻 |
|---|---|
| `grid-template-columns` | 열 너비 |
| `grid-template-rows` | 행 높이 |
| `repeat(3,1fr)` | 같은 크기 3칸 |
| `grid-template-areas` | 칸에 이름을 붙여 배치 |

`fr`은 남은 공간을 나누는 비율이다. `1fr 2fr 1fr`은 1:2:1이다.

```css
.container {
    display: grid;
    grid-template-columns: 200px 600px;
    grid-template-rows: 100px 220px 220px 100px;
    grid-template-areas:
        "a a"
        "b c"
        "b d"
        "e e";
}
.a { grid-area: a; }
```

| | float | flex | grid |
|---|---|---|---|
| 가로 배치 | 가능 | 가능 | 가능 |
| 세로 배치 | 제한적 | 가능 | 가능 |
| 행과 열 | 어렵다 | 1차원 | 2차원 |
| 정렬 | 제한적 | 편리 | 편리 |

</details>

<details>
<summary><b>반응형 웹 @media (css_6, css_7, css_15, css_16, css_18)</b></summary>

<br>

화면 크기에 따라 배치와 크기를 바꾼다.

```html
<meta name="viewport" content="width=device-width, initial-scale=1.0">
```

```css
@media screen and (max-width:600px) {
    .container { flex-direction: column; }               /* flex: 가로 → 세로 */
}
@media screen and (max-width:600px) {
    .container { grid-template-columns: 1fr; }           /* grid: 3칸 → 1칸 */
}
@media screen and (max-width:768px) {
    #nav, #section { width: auto; float: none; }         /* float 풀기 */
}
```

- 자주 쓰는 기준은 960px, 768px, 640px, 480px이다.
- Bootstrap 같은 CSS 라이브러리를 쓰면 class로 처리할 수 있다.

</details>

<details>
<summary><b>JSP 동작 과정 (jsp/basic_1.jsp)</b></summary>

<br>

1. 브라우저가 주소창으로 JSP를 요청한다.
2. 웹 서버가 요청을 받아 JSP, 서블릿 요청은 WAS(톰캣)에 넘긴다.
3. 톰캣이 `a.jsp`를 `a_jsp.java`로 바꾸고 `a_jsp.class`로 컴파일해서 실행한다.
4. 자바 코드는 서버에서 처리되고 브라우저에는 HTML만 전달된다.

```jsp
<%@ page import="com.sist.vo.*" %>
<%@ page import="com.sist.dao.*" %>
<%
    EmpDAO dao = EmpDAO.getInstance();
    List<EmpVO> list = dao.empListData();
%>
<% for (EmpVO vo : list) { %>
  <tr>
    <td><% out.println(vo.getEmpno()); %></td>
    <td><%= vo.getEname() %></td>
  </tr>
<% } %>
```

`<% out.println(값); %>`과 `<%= 값 %>`은 둘 다 화면에 출력한다.

</details>

<details>
<summary><b>서블릿 (EmpListServlet.java)</b></summary>

<br>

서블릿은 순수 자바로 만든 서버 프로그램이다.

| 메소드 | 역할 |
|---|---|
| `init()` | 초기 설정 |
| `service()` | 요청을 받아 응답. GET, POST를 모두 처리 |
| `doGet()` / `doPost()` | GET / POST만 처리 |
| `destroy()` | 메모리 해제 |

```java
@WebServlet("/EmpListServlet")
public class EmpListServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        List<EmpVO> list = EmpDAO.getInstance().empListData();
        for (EmpVO vo : list) {
            out.println("<tr><td>" + vo.getEmpno() + "</td></tr>");
        }
    }
}
```

| | 서블릿 | JSP |
|---|---|---|
| 형태 | 자바 안에 HTML 문자열 | HTML 안에 자바 |
| 장점 | 보안 | 화면 작성이 쉽다 |
| MVC 역할 | Controller | View |

DB 처리(DAO)는 Model이 맡는다. Spring도 서블릿을 기반으로 만든다.

| 요청 방식 | 용도 |
|---|---|
| GET | 조회 |
| POST | 등록 |
| PUT | 수정 |
| DELETE | 삭제 |

</details>

<details>
<summary><b>실습</b></summary>

<br>

| 한 일 |
|---|
| `HTMLCSSProject_5`의 `css_1` ~ `css_5`로 float, position 화면 분할을 실습했다 |
| `css_8` ~ `css_14`로 같은 화면을 flex와 grid로 만들었다 |
| `css_6`, `css_7`, `css_15` ~ `css_18`로 반응형 웹을 실습했다 |
| `JSPBasicProject_1`에서 사원 목록을 `basic_1.jsp`와 `EmpListServlet` 두 가지로 만들었다 |

</details>

<details>
<summary><b>더 알아볼 것</b></summary>

<br>

- `css_2`의 `height: 2 00px`는 공백 때문에 적용되지 않는다.
- `css_7`의 `aside { width: 30px; }`는 본문이 `70%`인 것을 보면 `30%`를 의도한 것으로 보인다.
- `css_15`, `css_18`은 600px 이하에서 세로 배치로 바꿀 때 `section`의 `flex: 1`을 그대로 둔다. 이 상태에서는 `height: 300px`가 의도대로 적용되지 않을 수 있으므로 `flex: none`을 넣고 비교해 볼 것.
- `EmpListServlet`은 `<thead>`를 두 번 출력한다.
- `EmpVO`에 `comm` 필드가 있지만 SQL에서 조회하지 않는다.

</details>

<details>
<summary><b>오늘 정리</b></summary>

<br>

- 메뉴, 좌우 분할은 flex, 카드 목록과 전체 화면은 grid가 편하다.
- flex, grid는 부모에 적용한다.
- 반응형은 viewport 설정과 `@media(max-width)`로 만든다.
- JSP는 서블릿으로 바뀌어 실행되고 브라우저에는 HTML만 간다.
- 화면은 JSP, 요청 처리는 서블릿, 데이터는 DAO가 맡는다.

</details>
