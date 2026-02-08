package com.demo.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.demo.dao.FeedbackRepo;
import com.demo.model.Feedback;

import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
@Service
@Transactional
@AllArgsConstructor
public class FeedbackServiceImpl implements FeedbackService {

	private final FeedbackRepo feedbackRepo;
	
	@Override
	public void savefeedback(Feedback feedback) {
		
		feedbackRepo.save(feedback);

	}

	@Override
	public List<Feedback> getAll() {
		return feedbackRepo.findAll();
	}
	
	@Override
	public Long countFeedback() {
		return feedbackRepo.count();
	}

}
