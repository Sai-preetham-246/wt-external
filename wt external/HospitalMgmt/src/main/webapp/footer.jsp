    </main>

    <!-- Footer Section -->
    <footer class="footer" style="margin-top: 40px; text-align: center; padding: 20px 0; border-top: 1px solid #e2e8f0; color: #64748b;">
        <div class="container">
            <p>&copy; <%= java.time.Year.now().getValue() %> VNR VJIET. Designed with precision for Hospital Management.</p>
        </div>
    </footer>

    <!-- Client-side Validation Logic -->
    <script>
        function validateForm(formId) {
            let isValid = true;
            const form = document.getElementById(formId);
            const inputs = form.querySelectorAll('input[required], select[required]');
            
            inputs.forEach(input => {
                const errorSpan = document.getElementById(input.id + 'Error');
                if (!input.value.trim()) {
                    input.style.borderColor = 'red'; // Should ideally use CSS variables like var(--danger-color)
                    if(errorSpan) {
                        errorSpan.style.display = 'block';
                        errorSpan.textContent = 'This field is required';
                        errorSpan.style.color = 'red';
                    }
                    isValid = false;
                } else {
                    input.style.borderColor = '#cbd5e1';
                    if(errorSpan) errorSpan.style.display = 'none';
                    
                    // specific validations
                    if (input.type === 'email' && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(input.value)) {
                        input.style.borderColor = 'red';
                        if(errorSpan) {
                            errorSpan.style.display = 'block';
                            errorSpan.textContent = 'Please enter a valid email address';
                            errorSpan.style.color = 'red';
                        }
                        isValid = false;
                    }
                    
                    if (input.name === 'phone' && !/^[0-9]{10}$/.test(input.value)) {
                        input.style.borderColor = 'red';
                        if(errorSpan) {
                            errorSpan.style.display = 'block';
                            errorSpan.textContent = 'Please enter a valid 10-digit phone number';
                            errorSpan.style.color = 'red';
                        }
                        isValid = false;
                    }
                }
            });
            
            return isValid;
        }
    </script>
</body>
</html>
