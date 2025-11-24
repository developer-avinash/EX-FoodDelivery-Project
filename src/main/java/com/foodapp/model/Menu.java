package com.foodapp.model;

public class Menu {
	
	
	
	private String menuId;
	private String restaurantId;
	private String name;
	private String description;
	private int price;
	private boolean isAvailable;
	private String imagePath;
	public String getMenuId() {
		return menuId;
	}
	public void setMenuId(String menuId2) {
		this.menuId = menuId2;
	}
	public String getRestaurantId() {
		return restaurantId;
	}
	public void setRestaurantId(String restaurantId) {
		this.restaurantId = restaurantId;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public int getPrice() {
		return price;
	}
	public void setPrice(int price) {
		this.price = price;
	}
	public boolean isAvailable() {
		return isAvailable;
	}
	public void setAvailable(boolean isAvailable) {
		this.isAvailable = isAvailable;
	}
	public String getImagePath() {
		return imagePath;
	}
	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}
	public Menu() {
		super();
	}
	public Menu(String menuId, String restaurantId, String name, String description, int price, boolean isAvailable,
			String imagePath) {
		super();
		this.menuId = menuId;
		this.restaurantId = restaurantId;
		this.name = name;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.imagePath = imagePath;
	}
	@Override
	public String toString() {
		return  menuId + "    " + restaurantId+"    "+"     "+ name+"    " 
				+ description + "    " + price + "     " + isAvailable + "    "+ imagePath;
	}


}
