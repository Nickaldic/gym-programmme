package com.dao;

import com.entity.QicaipingfenEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.QicaipingfenVO;
import com.entity.view.QicaipingfenView;


/**
 * 器材评分
 * 
 * @author 
 * @email 
 * @date 2023-01-17 14:57:29
 */
public interface QicaipingfenDao extends BaseMapper<QicaipingfenEntity> {
	
	List<QicaipingfenVO> selectListVO(@Param("ew") Wrapper<QicaipingfenEntity> wrapper);
	
	QicaipingfenVO selectVO(@Param("ew") Wrapper<QicaipingfenEntity> wrapper);
	
	List<QicaipingfenView> selectListView(@Param("ew") Wrapper<QicaipingfenEntity> wrapper);

	List<QicaipingfenView> selectListView(Pagination page,@Param("ew") Wrapper<QicaipingfenEntity> wrapper);
	
	QicaipingfenView selectView(@Param("ew") Wrapper<QicaipingfenEntity> wrapper);
	

}
