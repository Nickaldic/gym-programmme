package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.QicaipingfenEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.QicaipingfenVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.QicaipingfenView;


/**
 * 器材评分
 *
 * @author 
 * @email 
 * @date 2023-01-17 14:57:29
 */
public interface QicaipingfenService extends IService<QicaipingfenEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<QicaipingfenVO> selectListVO(Wrapper<QicaipingfenEntity> wrapper);
   	
   	QicaipingfenVO selectVO(@Param("ew") Wrapper<QicaipingfenEntity> wrapper);
   	
   	List<QicaipingfenView> selectListView(Wrapper<QicaipingfenEntity> wrapper);
   	
   	QicaipingfenView selectView(@Param("ew") Wrapper<QicaipingfenEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<QicaipingfenEntity> wrapper);
   	

}

