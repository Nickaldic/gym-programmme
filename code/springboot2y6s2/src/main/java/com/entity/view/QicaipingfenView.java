package com.entity.view;

import com.entity.QicaipingfenEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
 

/**
 * 器材评分
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2023-01-17 14:57:29
 */
@TableName("qicaipingfen")
public class QicaipingfenView  extends QicaipingfenEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public QicaipingfenView(){
	}
 
 	public QicaipingfenView(QicaipingfenEntity qicaipingfenEntity){
 	try {
			BeanUtils.copyProperties(this, qicaipingfenEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}
}
