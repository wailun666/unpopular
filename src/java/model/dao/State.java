package model.dao;

import dao.BusinessException;

public enum State {
	PERLIS("Perlis", "West"),
	KEDAH("Kedah", "West"),
	KELANTAN("Kelantan", "West"),
	PENANG("Penang", "West"),
	TERENGGANU("Terengganu", "West"),
	PAHANG("Pahang", "West"),
	NEGERI_SEMBILAN("Negeri Sembilan", "West"),
	PERAK("Perak", "West"),
	SELANGOR("Selangor", "West"),
	MELAKA("Melaka", "West"),
	JOHOR("Johor", "West"),

	SABAH("Sabah", "East"),
	SARAWAK("Sarawak", "East"),

	KUALA_LUMPUR("Kuala Lumpur", "West"),
	LABUAN("Labuan", "East"),
	PUTRAJAYA("Putrajaya", "West");
	
	private String fullname;
	private String region;
	
	private State(String fullname, String region) {
		this.fullname = fullname;
		this.region = region;
	}
	
	public static String getFullName(String state) throws BusinessException {
		for(State s : values()) {
			if(state.equals(s.name())) {
				return s.fullname;
			}
		}
		throw new BusinessException("State not found. ");
	}
	
	public static String getRegion(String state) throws BusinessException {
		for(State s : values()) {
			if(state.equals(s.name())) {
				return s.region;
			}
		}
		throw new BusinessException("State not found. ");
	}
	
	public static boolean isValidState(String name) {
		for(State s : values()) {
			if(s.fullname.equals(name)) {
				return true;
			}
		}
		return false;
	}
	
	
}