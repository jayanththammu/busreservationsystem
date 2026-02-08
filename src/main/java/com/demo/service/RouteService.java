package com.demo.service;

import java.util.List;

import com.demo.model.Route;

public interface RouteService {

	void addRoute(Route route);
	void updateRoute(Long id,Route route);
	void deleteRoutById(Long id);
	Route getRouteById(Long id);
	List<Route> getAllRoute();
	Long getCountOfRoutes();
}
