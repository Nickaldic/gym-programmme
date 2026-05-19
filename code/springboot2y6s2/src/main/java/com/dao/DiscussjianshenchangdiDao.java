package com.dao;

import com.entity.DiscussjianshenchangdiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.DiscussjianshenchangdiVO;
import com.entity.view.DiscussjianshenchangdiView;


/**
 * 健身场地评论表
 * 
 * @author 
 * @email 
 * @date 2023-01-17 14:57:30
 */
public interface DiscussjianshenchangdiDao extends BaseMapper<DiscussjianshenchangdiEntity> {
	
	List<DiscussjianshenchangdiVO> selectListVO(@Param("ew") Wrapper<DiscussjianshenchangdiEntity> wrapper);
	
	DiscussjianshenchangdiVO selectVO(@Param("ew") Wrapper<DiscussjianshenchangdiEntity> wrapper);
	
	List<DiscussjianshenchangdiView> selectListView(@Param("ew") Wrapper<DiscussjianshenchangdiEntity> wrapper);

	List<DiscussjianshenchangdiView> selectListView(Pagination page,@Param("ew") Wrapper<DiscussjianshenchangdiEntity> wrapper);
	
	DiscussjianshenchangdiView selectView(@Param("ew") Wrapper<DiscussjianshenchangdiEntity> wrapper);
	

}
