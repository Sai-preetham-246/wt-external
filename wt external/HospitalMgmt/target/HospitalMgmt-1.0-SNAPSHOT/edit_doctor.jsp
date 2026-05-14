<%@ include file="header.jsp" %>

<div class="card" style="max-width: 600px; margin: 2rem auto; padding: 2rem; background: white; border-radius: 8px; box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);">
    <h2 style="margin-top: 0; color: #0f172a; border-bottom: 2px solid #e2e8f0; padding-bottom: 1rem; margin-bottom: 1.5rem;">
        <i class="fas fa-user-edit" style="color: #0284c7;"></i> Edit Doctor Record
    </h2>
    
    <c:if test="${empty doctor}">
        <div style="background-color: #fef2f2; color: #991b1b; padding: 1rem; border-radius: 4px; margin-bottom: 1rem;">
            Doctor not found. <a href="${pageContext.request.contextPath}/doctors">Return to list.</a>
        </div>
    </c:if>

    <c:if test="${not empty doctor}">
        <form id="editDoctorForm" action="${pageContext.request.contextPath}/doctors" method="POST" onsubmit="return validateForm('editDoctorForm')">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="${doctor.id}">
            
            <div class="form-group" style="margin-bottom: 1.5rem;">
                <label for="name" style="display: block; margin-bottom: 0.5rem; font-weight: 500; color: #475569;">Full Name</label>
                <input type="text" id="name" name="name" required value="${doctor.name}"
                       style="width: 100%; padding: 0.75rem; border: 1px solid #cbd5e1; border-radius: 4px; box-sizing: border-box;">
                <span class="error-msg" id="nameError" style="display: none; font-size: 0.85rem; margin-top: 0.25rem;"></span>
            </div>
            
            <div class="form-group" style="margin-bottom: 1.5rem;">
                <label for="specialization" style="display: block; margin-bottom: 0.5rem; font-weight: 500; color: #475569;">Specialization</label>
                <select id="specialization" name="specialization" required 
                        style="width: 100%; padding: 0.75rem; border: 1px solid #cbd5e1; border-radius: 4px; box-sizing: border-box; background-color: white;">
                    <option value="">Select Specialization</option>
                    <option value="Cardiology" ${doctor.specialization == 'Cardiology' ? 'selected' : ''}>Cardiology</option>
                    <option value="Neurology" ${doctor.specialization == 'Neurology' ? 'selected' : ''}>Neurology</option>
                    <option value="Pediatrics" ${doctor.specialization == 'Pediatrics' ? 'selected' : ''}>Pediatrics</option>
                    <option value="Orthopedics" ${doctor.specialization == 'Orthopedics' ? 'selected' : ''}>Orthopedics</option>
                    <option value="General Medicine" ${doctor.specialization == 'General Medicine' ? 'selected' : ''}>General Medicine</option>
                    <option value="Dermatology" ${doctor.specialization == 'Dermatology' ? 'selected' : ''}>Dermatology</option>
                </select>
                <span class="error-msg" id="specializationError" style="display: none; font-size: 0.85rem; margin-top: 0.25rem;"></span>
            </div>
            
            <div class="form-group" style="margin-bottom: 1.5rem;">
                <label for="phone" style="display: block; margin-bottom: 0.5rem; font-weight: 500; color: #475569;">Phone Number</label>
                <input type="tel" id="phone" name="phone" required pattern="[0-9]{10}" value="${doctor.phone}"
                       style="width: 100%; padding: 0.75rem; border: 1px solid #cbd5e1; border-radius: 4px; box-sizing: border-box;">
                <span class="error-msg" id="phoneError" style="display: none; font-size: 0.85rem; margin-top: 0.25rem;"></span>
            </div>
            
            <div class="form-group" style="margin-bottom: 2rem;">
                <label for="email" style="display: block; margin-bottom: 0.5rem; font-weight: 500; color: #475569;">Email Address</label>
                <input type="email" id="email" name="email" required value="${doctor.email}"
                       style="width: 100%; padding: 0.75rem; border: 1px solid #cbd5e1; border-radius: 4px; box-sizing: border-box;">
                <span class="error-msg" id="emailError" style="display: none; font-size: 0.85rem; margin-top: 0.25rem;"></span>
            </div>
            
            <div style="display: flex; gap: 10px;">
                <button type="submit" class="btn btn-primary" style="padding: 0.75rem 1.5rem; background-color: #0284c7; color: white; border: none; border-radius: 4px; cursor: pointer; font-weight: 500; flex: 1;">
                    <i class="fas fa-save"></i> Update Doctor
                </button>
                <a href="${pageContext.request.contextPath}/doctors" style="padding: 0.75rem 1.5rem; background-color: #e2e8f0; color: #1e293b; text-decoration: none; border-radius: 4px; font-weight: 500; text-align: center; flex: 1;">
                    Cancel
                </a>
            </div>
        </form>
    </c:if>
</div>

<%@ include file="footer.jsp" %>
