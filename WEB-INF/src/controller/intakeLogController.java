package controller;

import dao.intakeLogDAO;
import model.users;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/logIntake")
public class intakeLogController extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Set response content type
        response.setContentType("text/plain");

        // Get session & user
        HttpSession session = request.getSession();
        users currentUser = (users) session.getAttribute("currentUser");

        if (currentUser == null) {
            response.getWriter().write("unauthorized");
            return;
        }

        try {
            int userId = currentUser.getId();
            int mealItemId = Integer.parseInt(request.getParameter("mealItemId"));
            String mealType = request.getParameter("mealType");

            intakeLogDAO dao = new intakeLogDAO();
            boolean success = dao.logMeal(userId, mealItemId, mealType);

            if (success) {
                response.getWriter().write("success");
            } else {
                response.getWriter().write("fail");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("error");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Optional: Prevent GET requests to this endpoint
        response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED, "GET method not supported");
    }
}
