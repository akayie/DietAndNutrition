package controller;


import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.*;

import dao.*;
@WebServlet("/LoginController")
public class loginController extends HttpServlet {
  userDAO sdao=new userDAO();
  RequestDispatcher rd;
  protected void doPost(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {
//	    int ID=Integer.parseInt(req.getParameter("id"));
//	    System.out.println("user ID:"+ID);

    String email=req.getParameter("email");
    String password=req.getParameter("password");
    System.out.println("user email:"+email);
    users user=sdao.checkin(email,password);
    if(user!=null){
        HttpSession session=req.getSession();
        session.setAttribute("User",user);

        int diseaseId = user.getDisease_id();  
        session.setAttribute("diseaseId", diseaseId);

        rd=req.getRequestDispatcher("/view/frontend/index.jsp");
        rd.forward(req, resp);
    }else{
        req.setAttribute("error", "Invalid email or password");
        rd=req.getRequestDispatcher("/view/frontend/userLogin.jsp");
        rd.forward(req, resp);
    }

}
  }