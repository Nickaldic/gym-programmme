package com.entity.view;

import com.entity.JiaolianpingfenEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
 

/**
 * 教练评分
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2023-01-17 14:57:29
 */
@TableName("jiaolianpingfen")
public class JiaolianpingfenView  extends JiaolianpingfenEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public JiaolianpingfenView(){
	}
 
 	public JiaolianpingfenView(JiaolianpingfenEntity jiaolianpingfenEntity){
 	try {
			BeanUtils.copyProperties(this, jiaolianpingfenEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}
}
