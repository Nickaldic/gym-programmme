package com.dao;

import com.entity.JiaolianpingfenEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.JiaolianpingfenVO;
import com.entity.view.JiaolianpingfenView;


/**
 * 教练评分
 * 
 * @author 
 * @email 
 * @date 2023-01-17 14:57:29
 */
public interface JiaolianpingfenDao extends BaseMapper<JiaolianpingfenEntity> {
	
	List<JiaolianpingfenVO> selectListVO(@Param("ew") Wrapper<JiaolianpingfenEntity> wrapper);
	
	JiaolianpingfenVO selectVO(@Param("ew") Wrapper<JiaolianpingfenEntity> wrapper);
	
	List<JiaolianpingfenView> selectListView(@Param("ew") Wrapper<JiaolianpingfenEntity> wrapper);

	List<JiaolianpingfenView> selectListView(Pagination page,@Param("ew") Wrapper<JiaolianpingfenEntity> wrapper);
	
	JiaolianpingfenView selectView(@Param("ew") Wrapper<JiaolianpingfenEntity> wrapper);
	

}
