package dao;



public class BusinessException extends Exception {
	public BusinessException() {
		super("Business Exception");
	}

	public BusinessException(String message) {
		super(message);
	}
}