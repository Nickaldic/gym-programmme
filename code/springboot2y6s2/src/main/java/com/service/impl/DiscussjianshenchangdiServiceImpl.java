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


import com.dao.DiscussjianshenchangdiDao;
import com.entity.DiscussjianshenchangdiEntity;
import com.service.DiscussjianshenchangdiService;
import com.entity.vo.DiscussjianshenchangdiVO;
import com.entity.view.DiscussjianshenchangdiView;

@Service("discussjianshenchangdiService")
public class DiscussjianshenchangdiServiceImpl extends ServiceImpl<DiscussjianshenchangdiDao, DiscussjianshenchangdiEntity> implements DiscussjianshenchangdiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<DiscussjianshenchangdiEntity> page = this.selectPage(
                new Query<DiscussjianshenchangdiEntity>(params).getPage(),
                new EntityWrapper<DiscussjianshenchangdiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<DiscussjianshenchangdiEntity> wrapper) {
		  Page<DiscussjianshenchangdiView> page =new Query<DiscussjianshenchangdiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<DiscussjianshenchangdiVO> selectListVO(Wrapper<DiscussjianshenchangdiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public DiscussjianshenchangdiVO selectVO(Wrapper<DiscussjianshenchangdiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<DiscussjianshenchangdiView> selectListView(Wrapper<DiscussjianshenchangdiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public DiscussjianshenchangdiView selectView(Wrapper<DiscussjianshenchangdiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
