package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.JiaolianpingfenEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.JiaolianpingfenVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.JiaolianpingfenView;


/**
 * 教练评分
 *
 * @author 
 * @email 
 * @date 2023-01-17 14:57:29
 */
public interface JiaolianpingfenService extends IService<JiaolianpingfenEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<JiaolianpingfenVO> selectListVO(Wrapper<JiaolianpingfenEntity> wrapper);
   	
   	JiaolianpingfenVO selectVO(@Param("ew") Wrapper<JiaolianpingfenEntity> wrapper);
   	
   	List<JiaolianpingfenView> selectListView(Wrapper<JiaolianpingfenEntity> wrapper);
   	
   	JiaolianpingfenView selectView(@Param("ew") Wrapper<JiaolianpingfenEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<JiaolianpingfenEntity> wrapper);
   	

}

