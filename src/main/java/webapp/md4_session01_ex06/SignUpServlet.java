package webapp.md4_session01_ex06;

import java.io.*;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

@WebServlet(name = "sighup", value = "/signup")
public class SignUpServlet extends HttpServlet {


    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String email = req.getParameter("email");
        String confirm = req.getParameter("confirm");
        String regex = "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.(com|vn)$";
        String passRegex = "^(?=.*[A-Z])(?=.*[a-z])(?=.*\\d)(?=.*[!@#$%^&*()_+]).{8,}$";
        boolean error = false;
        String success = "";
        if (username == null || username.trim().isEmpty()) {
            error = true;
            req.setAttribute("nameError", "Username is required");
        }
        if (password == null || password.trim().isEmpty() ||!password.matches(passRegex)) {
            error = true;
            req.setAttribute("passwordError", "Password is required");
        }
        if (email == null || email.trim().isEmpty()) {
            error = true;
            req.setAttribute("emailError", "Email is required");
        }
        if (confirm == null || confirm.trim().isEmpty()) {
            error = true;
            req.setAttribute("confirmError", "Confirm is required");
        }
        if (!password.equals(confirm)) {
            error = true;
            req.setAttribute("confirmError", "Confirm and passwords do not match");
        }
        if (!email.matches(regex)) {
            error = true;
            req.setAttribute("emailError", "Invalid email");
        }
        if (!error) {
            success = "Registered Successfully";
            req.setAttribute("success", success);
        }
        req.getRequestDispatcher("signup.jsp").forward(req,resp);
    }
}