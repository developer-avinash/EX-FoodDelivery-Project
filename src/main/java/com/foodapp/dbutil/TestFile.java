package com.foodapp.dbutil;

import java.util.Random;

public class TestFile {

	public static void main(String[] args) {

		String str = new TestFile().generateRestaurantId();
		System.out.println(str);

	}
	 private String generateRestaurantId() {
	        Random rand = new Random();

	        int part1 = rand.nextInt(9000) + 1000; // 4-digit random
	        int part2 = rand.nextInt(90) + 10;     // 2-digit random
	        long millis = System.currentTimeMillis() % 1000; // uniqueness

	        return "RST" + part1 + "EX" + part2 + millis;
	    }

}
