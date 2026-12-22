package com.sist.vo;
/*
 *   브라우저에 출력할 데이터를 모아서 전송할 목적
 *   
 *   
 */
import java.util.*;

import lombok.Data;
@Data
public class BoardVO {
	private int no,hit;
	private String name,subject,content,pwd;
	private Date regdate;
}
