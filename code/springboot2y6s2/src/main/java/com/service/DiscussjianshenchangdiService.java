package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.DiscussjianshenchangdiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.DiscussjianshenchangdiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.DiscussjianshenchangdiView;


/**
 * 健身场地评论表
 *
 * @author 
 * @email 
 * @date 2023-01-17 14:57:30
 */
public interface DiscussjianshenchangdiService extends IService<DiscussjianshenchangdiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<DiscussjianshenchangdiVO> selectListVO(Wrapper<DiscussjianshenchangdiEntity> wrapper);
   	
   	DiscussjianshenchangdiVO selectVO(@Param("ew") Wrapper<DiscussjianshenchangdiEntity> wrapper);
   	
   	List<DiscussjianshenchangdiView> selectListView(Wrapper<DiscussjianshenchangdiEntity> wrapper);
   	
   	DiscussjianshenchangdiView selectView(@Param("ew") Wrapper<DiscussjianshenchangdiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<DiscussjianshenchangdiEntity> wrapper);
   	

}

