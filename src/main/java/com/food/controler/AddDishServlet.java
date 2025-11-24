package com.food.controler;

import java.io.File;
import java.io.IOException;
import java.util.Random;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.foodapp.impl.MenuDaoImpl;
import com.foodapp.model.Menu;

@WebServlet("/addDish")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class AddDishServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final String UPLOAD_DIR = "images";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
    	HttpSession hs = req.getSession();

        try {
            // 1️⃣ Get all form parameters
            String restaurantId = req.getParameter("restaurantid");
            String name = req.getParameter("name");
            String description = req.getParameter("description");
            double price = Double.parseDouble(req.getParameter("price"));
            boolean isAvailable = "1".equals(req.getParameter("isAvailable"));

            // 2️⃣ Handle image upload
            Part filePart = req.getPart("image");
            String fileName = extractFileName(filePart);

            String appPath = req.getServletContext().getRealPath("");
            String uploadPath = appPath + File.separator + UPLOAD_DIR;

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            filePart.write(uploadPath + File.separator + fileName);
            String imagePath = UPLOAD_DIR + "/" + fileName;

            // 3️⃣ Generate unique dish/menu ID
            String menuId = generateMenuId();

            // 4️⃣ Create Menu object
            Menu menu = new Menu();
            menu.setMenuId(menuId);
            menu.setRestaurantId(restaurantId);
            menu.setName(name);
            menu.setDescription(description);
            menu.setPrice((int) price);
            menu.setAvailable(isAvailable);
            menu.setImagePath(imagePath);

            // 5️⃣ Save to database
            MenuDaoImpl dao = new MenuDaoImpl();
            int result = dao.insert(menu);

            // 6️⃣ Redirect based on result
            if (result > 0) {
            	hs.setAttribute("dish", "Dish Added Successfully");
                res.sendRedirect("success.jsp");
            } else {
            	hs.setAttribute("dish", "Dish Not Added");
                res.sendRedirect("error.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("error.jsp");
        }
    }

    // Extract file name from part
    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String s : contentDisp.split(";")) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf('=') + 2, s.length() - 1);
            }
        }
        return "";
    }

    // Generate unique menu/dish ID
    private String generateMenuId() {
        Random rand = new Random();
        int part1 = rand.nextInt(9000) + 1000;
        long millis = System.currentTimeMillis() % 10000;
        return "MNU" + part1 + "D" + millis;
    }
}
