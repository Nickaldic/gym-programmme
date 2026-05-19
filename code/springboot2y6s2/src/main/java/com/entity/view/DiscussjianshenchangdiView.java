package com.entity.view;

import com.entity.DiscussjianshenchangdiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
 

/**
 * 健身场地评论表
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2023-01-17 14:57:30
 */
@TableName("discussjianshenchangdi")
public class DiscussjianshenchangdiView  extends DiscussjianshenchangdiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public DiscussjianshenchangdiView(){
	}
 
 	public DiscussjianshenchangdiView(DiscussjianshenchangdiEntity discussjianshenchangdiEntity){
 	try {
			BeanUtils.copyProperties(this, discussjianshenchangdiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}
}
