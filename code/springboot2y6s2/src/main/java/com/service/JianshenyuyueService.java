package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.JianshenyuyueEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.JianshenyuyueVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.JianshenyuyueView;


/**
 * 健身预约
 *
 * @author 
 * @email 
 * @date 2023-01-17 14:57:29
 */
public interface JianshenyuyueService extends IService<JianshenyuyueEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<JianshenyuyueVO> selectListVO(Wrapper<JianshenyuyueEntity> wrapper);
   	
   	JianshenyuyueVO selectVO(@Param("ew") Wrapper<JianshenyuyueEntity> wrapper);
   	
   	List<JianshenyuyueView> selectListView(Wrapper<JianshenyuyueEntity> wrapper);
   	
   	JianshenyuyueView selectView(@Param("ew") Wrapper<JianshenyuyueEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<JianshenyuyueEntity> wrapper);
   	

    List<Map<String, Object>> selectValue(Map<String, Object> params,Wrapper<JianshenyuyueEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(Map<String, Object> params,Wrapper<JianshenyuyueEntity> wrapper);

    List<Map<String, Object>> selectGroup(Map<String, Object> params,Wrapper<JianshenyuyueEntity> wrapper);



}

