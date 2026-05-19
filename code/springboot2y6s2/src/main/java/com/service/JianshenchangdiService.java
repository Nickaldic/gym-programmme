package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.JianshenchangdiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.JianshenchangdiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.JianshenchangdiView;


/**
 * 健身场地
 *
 * @author 
 * @email 
 * @date 2023-01-17 14:57:29
 */
public interface JianshenchangdiService extends IService<JianshenchangdiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<JianshenchangdiVO> selectListVO(Wrapper<JianshenchangdiEntity> wrapper);
   	
   	JianshenchangdiVO selectVO(@Param("ew") Wrapper<JianshenchangdiEntity> wrapper);
   	
   	List<JianshenchangdiView> selectListView(Wrapper<JianshenchangdiEntity> wrapper);
   	
   	JianshenchangdiView selectView(@Param("ew") Wrapper<JianshenchangdiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<JianshenchangdiEntity> wrapper);
   	

}

