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


import com.dao.JianshenyuyueDao;
import com.entity.JianshenyuyueEntity;
import com.service.JianshenyuyueService;
import com.entity.vo.JianshenyuyueVO;
import com.entity.view.JianshenyuyueView;

@Service("jianshenyuyueService")
public class JianshenyuyueServiceImpl extends ServiceImpl<JianshenyuyueDao, JianshenyuyueEntity> implements JianshenyuyueService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<JianshenyuyueEntity> page = this.selectPage(
                new Query<JianshenyuyueEntity>(params).getPage(),
                new EntityWrapper<JianshenyuyueEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<JianshenyuyueEntity> wrapper) {
		  Page<JianshenyuyueView> page =new Query<JianshenyuyueView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<JianshenyuyueVO> selectListVO(Wrapper<JianshenyuyueEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public JianshenyuyueVO selectVO(Wrapper<JianshenyuyueEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<JianshenyuyueView> selectListView(Wrapper<JianshenyuyueEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public JianshenyuyueView selectView(Wrapper<JianshenyuyueEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}

    @Override
    public List<Map<String, Object>> selectValue(Map<String, Object> params, Wrapper<JianshenyuyueEntity> wrapper) {
        return baseMapper.selectValue(params, wrapper);
    }

    @Override
    public List<Map<String, Object>> selectTimeStatValue(Map<String, Object> params, Wrapper<JianshenyuyueEntity> wrapper) {
        return baseMapper.selectTimeStatValue(params, wrapper);
    }

    @Override
    public List<Map<String, Object>> selectGroup(Map<String, Object> params, Wrapper<JianshenyuyueEntity> wrapper) {
        return baseMapper.selectGroup(params, wrapper);
    }




}
