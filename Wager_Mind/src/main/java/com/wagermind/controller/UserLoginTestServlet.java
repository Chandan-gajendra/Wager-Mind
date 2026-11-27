package com.wagermind.controller;

import java.io.IOException;

import com.wagermind.service.AuthService;
import com.wagermind.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/user-login-test")
public class UserLoginTestServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain;charset=UTF-8");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null) {
            response.getWriter().println("Provide username and password in the URL.");
            response.getWriter().println(
                "Example: /Wager_Mind/user-login-test?username=YOUR_USERNAME&password=YOUR_PASSWORD"
            );
            return;
        }

        try {
            User user = authService.login(email, password);

            if (user != null) {

                jakarta.servlet.http.HttpSession session =
                        request.getSession(true);

                session.setAttribute("loggedInUser", user);
                Object savedUser = session.getAttribute("loggedInUser");

                if (savedUser != null) {
                    response.getWriter().println("SESSION PERSISTENCE TEST PASSED!");
                } else {
                    response.getWriter().println("SESSION PERSISTENCE TEST FAILED!");
                }

                response.getWriter().println("USER LOGIN TEST PASSED!");
                response.getWriter().println("User ID: " + user.getUserId());
                response.getWriter().println("SESSION CREATED!");
                response.getWriter().println(
                        "Session ID: " + session.getId());
            }else {
                response.getWriter().println("LOGIN REJECTED!");
            }

        } catch (Exception e) {
        	response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().println("LOGIN TEST FAILED: " + e.getMessage());
            e.printStackTrace();
        }
    }
}