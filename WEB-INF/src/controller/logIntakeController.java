package controller;

import dao.DietLogDAO;
import model.users;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/logIntake")
public class logIntakeController extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("application/json");

        users user = (users) req.getSession().getAttribute("User");
        if(user == null){
            resp.getWriter().print("{\"status\":\"fail\",\"message\":\"Not logged in\"}");
            return;
        }

        int userId = user.getId();
        String foodName = req.getParameter("foodName");
        String status = req.getParameter("status");

        DietLogDAO dao = new DietLogDAO();
        boolean saved = dao.logStatus(userId, foodName, status);
        int progress = dao.getProgress(userId);

        PrintWriter out = resp.getWriter();
        if(saved){
            out.print("{\"status\":\"success\",\"progress\":" + progress + "}");
        } else {
            out.print("{\"status\":\"fail\"}");
        }
    }
}



