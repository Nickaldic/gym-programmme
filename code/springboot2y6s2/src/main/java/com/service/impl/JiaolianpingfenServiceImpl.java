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


import com.dao.JiaolianpingfenDao;
import com.entity.JiaolianpingfenEntity;
import com.service.JiaolianpingfenService;
import com.entity.vo.JiaolianpingfenVO;
import com.entity.view.JiaolianpingfenView;

@Service("jiaolianpingfenService")
public class JiaolianpingfenServiceImpl extends ServiceImpl<JiaolianpingfenDao, JiaolianpingfenEntity> implements JiaolianpingfenService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<JiaolianpingfenEntity> page = this.selectPage(
                new Query<JiaolianpingfenEntity>(params).getPage(),
                new EntityWrapper<JiaolianpingfenEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<JiaolianpingfenEntity> wrapper) {
		  Page<JiaolianpingfenView> page =new Query<JiaolianpingfenView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<JiaolianpingfenVO> selectListVO(Wrapper<JiaolianpingfenEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public JiaolianpingfenVO selectVO(Wrapper<JiaolianpingfenEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<JiaolianpingfenView> selectListView(Wrapper<JiaolianpingfenEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public JiaolianpingfenView selectView(Wrapper<JiaolianpingfenEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
