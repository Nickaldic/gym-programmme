package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.JianshenchangdiDao;
import com.entity.JianshenchangdiEntity;
import com.service.JianshenchangdiService;
import com.entity.vo.JianshenchangdiVO;
import com.entity.view.JianshenchangdiView;

@Service("jianshenchangdiService")
public class JianshenchangdiServiceImpl extends ServiceImpl<JianshenchangdiDao, JianshenchangdiEntity> implements JianshenchangdiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<JianshenchangdiEntity> page = this.selectPage(
                new Query<JianshenchangdiEntity>(params).getPage(),
                new EntityWrapper<JianshenchangdiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<JianshenchangdiEntity> wrapper) {
		  Page<JianshenchangdiView> page =new Query<JianshenchangdiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<JianshenchangdiVO> selectListVO(Wrapper<JianshenchangdiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public JianshenchangdiVO selectVO(Wrapper<JianshenchangdiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<JianshenchangdiView> selectListView(Wrapper<JianshenchangdiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public JianshenchangdiView selectView(Wrapper<JianshenchangdiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
