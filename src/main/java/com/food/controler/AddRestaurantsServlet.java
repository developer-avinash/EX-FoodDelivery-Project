package com.food.controler;

import java.io.File;
import java.io.IOException;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import com.foodapp.impl.RestaurantDaoImpl;
import com.foodapp.model.Restaurant;

@WebServlet("/addRestros")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class AddRestaurantsServlet extends HttpServlet {

    private static final long serialVersionUID = -6846799415679047114L;
    private static final String UPLOAD_DIR = "images";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // ✅ 1️⃣ Get form data
        String name = req.getParameter("name");
        String cuisineType = req.getParameter("cuisine_type");
        int deliveryTime = Integer.parseInt(req.getParameter("delivery_time"));
        String address = req.getParameter("address");
        String ratings = req.getParameter("ratings");
        String isActive = req.getParameter("isActive");

        // ✅ 2️⃣ Handle image upload
        Part filePart = req.getPart("imagepath");
        String fileName = System.currentTimeMillis() + "_" + extractFileName(filePart); // unique file name

        // 🔹 Fix: Save to real webapp/images folder (not target folder)
        String appPath = req.getServletContext().getRealPath("");
        String basePath = appPath;

        // Check if appPath contains "target" or "build" to remove it
        if (basePath.contains("target")) {
            basePath = basePath.substring(0, basePath.indexOf("target"));
        } else if (basePath.contains("build")) {
            basePath = basePath.substring(0, basePath.indexOf("build"));
        }

        // Construct upload path inside src/main/webapp/images
        String uploadPath = basePath + "src" + File.separator + "main" + File.separator + "webapp" + File.separator + UPLOAD_DIR;

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        // ✅ Save image file
        filePart.write(uploadPath + File.separator + fileName);

        // ✅ Set path for JSP access (relative to web root)
        String imagePath = UPLOAD_DIR + "/" + fileName;

        // ✅ 3️⃣ Generate unique Restaurant ID
        String restaurantId = generateRestaurantId();

        // ✅ 4️⃣ Create Restaurant object
        Restaurant restaurant = new Restaurant();
        restaurant.setRestaurantId(restaurantId);
        restaurant.setName(name);
        restaurant.setCuisineType(cuisineType);
        restaurant.setDeliveryTime(deliveryTime);
        restaurant.setAddress(address);
        restaurant.setRatings((float) Double.parseDouble(ratings));
        restaurant.setActive(Boolean.parseBoolean(isActive));
        restaurant.setImagePath(imagePath);

        // ✅ 5️⃣ Call DAO to save data
        RestaurantDaoImpl dao = new RestaurantDaoImpl();
        int isSaved = dao.insert(restaurant);

        // ✅ 6️⃣ Redirect based on result
        if (isSaved > 0) {
        	req.getSession().setAttribute("restaurant", "Restaurant Added Successfully");
            res.sendRedirect("success.jsp");
        } else {
            res.sendRedirect("error.jsp");
        }
    }

    // 🔹 Extract uploaded filename
    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String s : contentDisp.split(";")) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf('=') + 2, s.length() - 1);
            }
        }
        return "";
    }

    // 🔹 Custom Restaurant ID generator (unique + formatted)
    private String generateRestaurantId() {
        Random rand = new Random();

        int part1 = rand.nextInt(9000) + 1000; // 4-digit random
        int part2 = rand.nextInt(90) + 10;     // 2-digit random
        long millis = System.currentTimeMillis() % 1000; // uniqueness

        return "RST" + part1 + "EX" + part2 + millis;
    }
}
