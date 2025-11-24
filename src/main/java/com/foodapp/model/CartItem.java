package com.foodapp.model;

public class CartItem {
	
	
	
	private String menu_id;
	private String restaurantid;
	private String name;
	private int quantity;
	private int price;
	
	
	
	public CartItem() {
		super();
	}


	public CartItem( String menu_id, String restaurantid, String name, int quantity, int price) {
		super();
		
		this.menu_id = menu_id;
		this.restaurantid = restaurantid;
		this.name = name;
		this.quantity = quantity;
		this.price = price;
	}
	
	


	public String getMenu_id() {
		return menu_id;
	}


	public void setMenu_id(String menu_id) {
		this.menu_id = menu_id;
	}


	public String getRestaurantid() {
		return restaurantid;
	}


	public void setRestaurantid(String restaurantid) {
		this.restaurantid = restaurantid;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public int getQuantity() {
		return quantity;
	}


	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}


	public int getPrice() {
		return price;
	}


	public void setPrice(int price) {
		this.price = price;
	}


	@Override
	public String toString() {
		return   menu_id + "  " + restaurantid + "  "
				+ name + "  " + quantity + "  " + price ;
	}


}
