package com.vnrvjiet.hospital.servlet;

import com.vnrvjiet.hospital.dao.DoctorDAO;
import com.vnrvjiet.hospital.model.Doctor;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/doctors")
public class DoctorServlet extends HttpServlet {
    private DoctorDAO doctorDAO;

    @Override
    public void init() throws ServletException {
        doctorDAO = new DoctorDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "new":
                    showNewForm(req, resp);
                    break;
                case "edit":
                    showEditForm(req, resp);
                    break;
                case "delete":
                    deleteDoctor(req, resp);
                    break;
                case "list":
                default:
                    listDoctors(req, resp);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if ("insert".equals(action)) {
                insertDoctor(req, resp);
            } else if ("update".equals(action)) {
                updateDoctor(req, resp);
            } else {
                doGet(req, resp);
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    private void listDoctors(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Doctor> listDoctor = doctorDAO.getAllDoctors();
        String search = req.getParameter("search");
        
        if (search != null && !search.trim().isEmpty()) {
            final String searchLower = search.toLowerCase();
            listDoctor = listDoctor.stream()
                .filter(d -> d.getName().toLowerCase().contains(searchLower) || 
                             d.getSpecialization().toLowerCase().contains(searchLower))
                .collect(Collectors.toList());
        }

        req.setAttribute("listDoctor", listDoctor);
        req.setAttribute("searchQuery", search);
        RequestDispatcher dispatcher = req.getRequestDispatcher("index.jsp");
        dispatcher.forward(req, resp);
    }

    private void showNewForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        RequestDispatcher dispatcher = req.getRequestDispatcher("add_doctor.jsp");
        dispatcher.forward(req, resp);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Doctor existingDoctor = doctorDAO.getAllDoctors().stream()
                .filter(d -> d.getId() == id).findFirst().orElse(null);
        RequestDispatcher dispatcher = req.getRequestDispatcher("edit_doctor.jsp");
        req.setAttribute("doctor", existingDoctor);
        dispatcher.forward(req, resp);
    }

    private void insertDoctor(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String name = req.getParameter("name");
        String specialization = req.getParameter("specialization");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");

        Doctor newDoctor = new Doctor(0, name, specialization, phone, email);
        doctorDAO.addDoctor(newDoctor);
        resp.sendRedirect("doctors?action=list&msg=success");
    }

    private void updateDoctor(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        String specialization = req.getParameter("specialization");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");

        Doctor doctor = new Doctor(id, name, specialization, phone, email);
        doctorDAO.updateDoctor(doctor);
        resp.sendRedirect("doctors?action=list&msg=updated");
    }

    private void deleteDoctor(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        doctorDAO.deleteDoctor(id);
        resp.sendRedirect("doctors?action=list&msg=deleted");
    }
}
