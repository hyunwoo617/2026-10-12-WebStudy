package com.sist.vo;

import lombok.Data;

/*
 * 		NO         NUMBER(38)     
		NAME       VARCHAR2(4000) 
		TYPE       VARCHAR2(4000) 
		PHONE      VARCHAR2(4000) 
		ADDRESS    VARCHAR2(4000) 
		PRICE      VARCHAR2(4000) 
		SCORE      NUMBER(38,1)   
		THEME      VARCHAR2(4000) 
		TIME       VARCHAR2(4000) 
		RESERVE    VARCHAR2(4000) 
		PARKING    VARCHAR2(128)  
		CONTENT    VARCHAR2(4000) 
		POSTER     VARCHAR2(4000) 
		HIT        NUMBER(38)
 */
@Data
public class FoodVO {
	private int no,hit;
	private String name,type,phone,address,price,theme,
	               time,reserve,parking,content,poster;
	private double score;
}
