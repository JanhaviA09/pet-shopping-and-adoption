import com.mycompany.petbuddyy.entities.Petd;
import com.mycompany.petbuddyy.helper.FactoryProvider;
import org.hibernate.Session;
import org.hibernate.Transaction;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;

@MultipartConfig
public class AdddPetServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Getting form data
        String petName = request.getParameter("petName");
        String petType = request.getParameter("petType");
        String location = request.getParameter("location");

        // Handle file upload
        String fileName = null;
        Part filePart = request.getPart("petPhoto");  // Pet photo part
        if (filePart != null && filePart.getSize() > 0) {
            fileName = getFileName(filePart);
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads" + File.separator + fileName;
            // Removed mkdir() as per user preference
            filePart.write(uploadPath);  // Save uploaded file
        }

        // Save pet information using Hibernate
        try {
            // Create a Pet object
            Petd pet = new Petd(petName, petType, location, fileName);

            // Open Hibernate session and save the pet
            Session session = FactoryProvider.getFactory().openSession();
            Transaction tx = session.beginTransaction();
            session.save(pet);
            tx.commit();
            session.close();

            // Redirect to petsList.jsp to show all pets
            response.sendRedirect("petsList.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addPet.jsp?error=Error%20while%20adding%20pet");
        }
    }

    // Utility method to get the file name from Part
    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        for (String cd : contentDisposition.split(";")) {
            if (cd.trim().startsWith("filename")) {
                return cd.substring(cd.indexOf('=') + 2, cd.length() - 1);
            }
        }
        return null;
    }
}
