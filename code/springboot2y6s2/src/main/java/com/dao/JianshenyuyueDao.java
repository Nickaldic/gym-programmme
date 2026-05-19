package com.dao;

import com.entity.JianshenyuyueEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.JianshenyuyueVO;
import com.entity.view.JianshenyuyueView;


/**
 * 健身预约
 * 
 * @author 
 * @email 
 * @date 2023-01-17 14:57:29
 */
public interface JianshenyuyueDao extends BaseMapper<JianshenyuyueEntity> {
	
	List<JianshenyuyueVO> selectListVO(@Param("ew") Wrapper<JianshenyuyueEntity> wrapper);
	
	JianshenyuyueVO selectVO(@Param("ew") Wrapper<JianshenyuyueEntity> wrapper);
	
	List<JianshenyuyueView> selectListView(@Param("ew") Wrapper<JianshenyuyueEntity> wrapper);

	List<JianshenyuyueView> selectListView(Pagination page,@Param("ew") Wrapper<JianshenyuyueEntity> wrapper);
	
	JianshenyuyueView selectView(@Param("ew") Wrapper<JianshenyuyueEntity> wrapper);
	

    List<Map<String, Object>> selectValue(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<JianshenyuyueEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<JianshenyuyueEntity> wrapper);

    List<Map<String, Object>> selectGroup(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<JianshenyuyueEntity> wrapper);



}
