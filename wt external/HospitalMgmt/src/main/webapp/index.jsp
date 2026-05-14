<%@ include file="header.jsp" %>

<div style="display: flex; justify-content: space-between; align-items: center; margin: 2rem 0 1rem 0;">
    <h3 style="margin: 0;"><i class="fas fa-list"></i> Doctor Directory</h3>
    <a href="${pageContext.request.contextPath}/doctors?action=new" class="btn btn-primary" style="text-decoration: none; padding: 0.5rem 1rem; border-radius: 4px; background-color: #0284c7; color: white;">
        <i class="fas fa-plus"></i> Register New Doctor
    </a>
</div>

<c:if test="${not empty param.msg}">
    <c:choose>
        <c:when test="${param.msg == 'success'}">
            <div style="background-color: #dcfce7; color: #166534; padding: 1rem; border-radius: 4px; margin-bottom: 1rem;">
                Doctor added successfully!
            </div>
        </c:when>
        <c:when test="${param.msg == 'updated'}">
            <div style="background-color: #dcfce7; color: #166534; padding: 1rem; border-radius: 4px; margin-bottom: 1rem;">
                Doctor record updated successfully!
            </div>
        </c:when>
        <c:when test="${param.msg == 'deleted'}">
            <div style="background-color: #dcfce7; color: #166534; padding: 1rem; border-radius: 4px; margin-bottom: 1rem;">
                Doctor record deleted successfully!
            </div>
        </c:when>
    </c:choose>
</c:if>

<form method="GET" action="${pageContext.request.contextPath}/doctors" style="margin-bottom: 1.5rem; display: flex; gap: 10px;">
    <input type="hidden" name="action" value="list">
    <input type="text" name="search" placeholder="Search by name or specialization..." 
           value="<c:out value='${searchQuery}'/>" 
           style="flex: 1; padding: 0.5rem; border: 1px solid #cbd5e1; border-radius: 4px;">
    <button type="submit" class="btn btn-primary" style="padding: 0.5rem 1.5rem; background-color: #0284c7; color: white; border: none; border-radius: 4px; cursor: pointer;">
        <i class="fas fa-search"></i> Search
    </button>
    <c:if test="${not empty searchQuery}">
        <a href="${pageContext.request.contextPath}/doctors?action=list" style="padding: 0.5rem 1.5rem; background-color: #e2e8f0; color: #1e293b; text-decoration: none; border-radius: 4px; display: flex; align-items: center;">Clear</a>
    </c:if>
</form>

<section class="card" style="padding: 1.5rem; background: white; border-radius: 8px; box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);">
    <div class="table-responsive" style="overflow-x: auto;">
        <table id="doctorsTable" style="width: 100%; border-collapse: collapse;">
            <thead>
                <tr style="background-color: #f8fafc; border-bottom: 2px solid #e2e8f0;">
                    <th style="padding: 1rem; text-align: left; font-weight: 600; color: #475569;">ID</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; color: #475569;">Name</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; color: #475569;">Specialization</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; color: #475569;">Phone</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; color: #475569;">Email</th>
                    <th style="padding: 1rem; text-align: center; font-weight: 600; color: #475569;">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty listDoctor}">
                        <tr>
                            <td colspan="6" style="text-align: center; padding: 2rem; color: #64748b;">No records found.</td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="doctor" items="${listDoctor}">
                            <tr style="border-bottom: 1px solid #e2e8f0;">
                                <td style="padding: 1rem; color: #334155;">${doctor.id}</td>
                                <td style="padding: 1rem; color: #0f172a; font-weight: 500;">${doctor.name}</td>
                                <td style="padding: 1rem;">
                                    <span style="background-color: #e0f2fe; color: #0369a1; padding: 0.2rem 0.6rem; border-radius: 9999px; font-size: 0.85rem; font-weight: 500;">
                                        ${doctor.specialization}
                                    </span>
                                </td>
                                <td style="padding: 1rem; color: #334155;">${doctor.phone}</td>
                                <td style="padding: 1rem; color: #334155;">${doctor.email}</td>
                                <td style="padding: 1rem; text-align: center;">
                                    <a href="${pageContext.request.contextPath}/doctors?action=edit&id=${doctor.id}" 
                                       style="color: #0284c7; text-decoration: none; margin-right: 10px; font-weight: 500;">
                                        <i class="fas fa-edit"></i> Edit
                                    </a>
                                    <a href="${pageContext.request.contextPath}/doctors?action=delete&id=${doctor.id}" 
                                       onclick="return confirm('Are you sure you want to delete Dr. ${doctor.name}?');" 
                                       style="color: #ef4444; text-decoration: none; font-weight: 500;">
                                        <i class="fas fa-trash"></i> Delete
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
</section>

<%@ include file="footer.jsp" %>
