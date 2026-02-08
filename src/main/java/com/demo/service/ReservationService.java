package com.demo.service;

import java.util.List;

import com.demo.model.Reservation;

public interface ReservationService {
	Long saveReservation(Reservation reservation, Long busId, Integer seatsRequired);

	Reservation getReservationById(Long id);
	
	List<Reservation> getAll();
	
	
	Long countReservations();

}
