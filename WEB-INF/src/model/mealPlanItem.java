package model;

public class mealPlanItem {
	private int id;
	private int disease_id;
	private int energyFood_id;
	private int bodyBuildingFood_id;
	private int ProtectiveFood_id;
	private String note;
	private String meal_time;
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public int getDisease_id() {
		return disease_id;
	}
	public void setDisease_id(int disease_id) {
		this.disease_id = disease_id;
	}
	public int getEnergyFood_id() {
		return energyFood_id;
	}
	public void setEnergyFood_id(int energyFood_id) {
		this.energyFood_id = energyFood_id;
	}
	public int getBodyBuildingFood_id() {
		return bodyBuildingFood_id;
	}
	public void setBodyBuildingFood_id(int bodyBuildingFood_id) {
		this.bodyBuildingFood_id = bodyBuildingFood_id;
	}
	public int getProtectiveFood_id() {
		return ProtectiveFood_id;
	}
	public void setProtectiveFood_id(int protectiveFood_id) {
		ProtectiveFood_id = protectiveFood_id;
	}
	public String getNote() {
		return note;
	}
	public void setNote(String note) {
		this.note = note;
	}
	public String getMeal_time() {
		return meal_time;
	}
	public void setMeal_time(String meal_time) {
		this.meal_time = meal_time;
	}


}
