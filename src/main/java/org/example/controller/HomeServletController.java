package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.CategoryDAO;
import org.example.model.Category;

import java.io.IOException;
import java.util.List;

@WebServlet("/home")
public class HomeServletController extends HttpServlet {
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Category> categories = categoryDAO.getAllCategories();

        request.setAttribute("categories", categories);

        request.getRequestDispatcher("/home.jsp").forward(request, response);
    }
}
