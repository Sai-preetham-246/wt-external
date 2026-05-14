<%@ include file="header.jsp" %>

<div class="card" style="max-width: 600px; margin: 2rem auto; padding: 2rem; background: white; border-radius: 8px; box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);">
    <h2 style="margin-top: 0; color: #0f172a; border-bottom: 2px solid #e2e8f0; padding-bottom: 1rem; margin-bottom: 1.5rem;">
        <i class="fas fa-user-md" style="color: #0284c7;"></i> Add New Doctor
    </h2>
    
    <form id="addDoctorForm" action="${pageContext.request.contextPath}/doctors" method="POST" onsubmit="return validateForm('addDoctorForm')">
        <input type="hidden" name="action" value="insert">
        
        <div class="form-group" style="margin-bottom: 1.5rem;">
            <label for="name" style="display: block; margin-bottom: 0.5rem; font-weight: 500; color: #475569;">Full Name</label>
            <input type="text" id="name" name="name" required placeholder="Dr. John Doe" 
                   style="width: 100%; padding: 0.75rem; border: 1px solid #cbd5e1; border-radius: 4px; box-sizing: border-box;">
            <span class="error-msg" id="nameError" style="display: none; font-size: 0.85rem; margin-top: 0.25rem;"></span>
        </div>
        
        <div class="form-group" style="margin-bottom: 1.5rem;">
            <label for="specialization" style="display: block; margin-bottom: 0.5rem; font-weight: 500; color: #475569;">Specialization</label>
            <select id="specialization" name="specialization" required 
                    style="width: 100%; padding: 0.75rem; border: 1px solid #cbd5e1; border-radius: 4px; box-sizing: border-box; background-color: white;">
                <option value="" disabled selected>Select Specialization</option>
                <option value="Cardiology">Cardiology</option>
                <option value="Neurology">Neurology</option>
                <option value="Pediatrics">Pediatrics</option>
                <option value="Orthopedics">Orthopedics</option>
                <option value="General Medicine">General Medicine</option>
                <option value="Dermatology">Dermatology</option>
            </select>
            <span class="error-msg" id="specializationError" style="display: none; font-size: 0.85rem; margin-top: 0.25rem;"></span>
        </div>
        
        <div class="form-group" style="margin-bottom: 1.5rem;">
            <label for="phone" style="display: block; margin-bottom: 0.5rem; font-weight: 500; color: #475569;">Phone Number</label>
            <input type="tel" id="phone" name="phone" required placeholder="10-digit number" pattern="[0-9]{10}"
                   style="width: 100%; padding: 0.75rem; border: 1px solid #cbd5e1; border-radius: 4px; box-sizing: border-box;">
            <span class="error-msg" id="phoneError" style="display: none; font-size: 0.85rem; margin-top: 0.25rem;"></span>
        </div>
        
        <div class="form-group" style="margin-bottom: 2rem;">
            <label for="email" style="display: block; margin-bottom: 0.5rem; font-weight: 500; color: #475569;">Email Address</label>
            <input type="email" id="email" name="email" required placeholder="doctor@vnrvjiet.in"
                   style="width: 100%; padding: 0.75rem; border: 1px solid #cbd5e1; border-radius: 4px; box-sizing: border-box;">
            <span class="error-msg" id="emailError" style="display: none; font-size: 0.85rem; margin-top: 0.25rem;"></span>
        </div>
        
        <div style="display: flex; gap: 10px;">
            <button type="submit" class="btn btn-primary" style="padding: 0.75rem 1.5rem; background-color: #0284c7; color: white; border: none; border-radius: 4px; cursor: pointer; font-weight: 500; flex: 1;">
                <i class="fas fa-save"></i> Save Doctor
            </button>
            <a href="${pageContext.request.contextPath}/doctors" style="padding: 0.75rem 1.5rem; background-color: #e2e8f0; color: #1e293b; text-decoration: none; border-radius: 4px; font-weight: 500; text-align: center; flex: 1;">
                Cancel
            </a>
        </div>
    </form>
</div>

<%@ include file="footer.jsp" %>
