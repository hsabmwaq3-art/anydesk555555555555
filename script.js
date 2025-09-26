// Smooth scrolling for navigation links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});

// Header scroll effect
window.addEventListener('scroll', function() {
    const header = document.querySelector('.header');
    if (window.scrollY > 100) {
        header.style.background = 'rgba(30, 60, 114, 0.95)';
        header.style.backdropFilter = 'blur(10px)';
    } else {
        header.style.background = 'linear-gradient(135deg, #1e3c72, #2a5298)';
        header.style.backdropFilter = 'none';
    }
});

// Animate elements on scroll
const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -50px 0px'
};

const observer = new IntersectionObserver(function(entries) {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.classList.add('fade-in-up');
        }
    });
}, observerOptions);

// Observe service cards and area cards
document.addEventListener('DOMContentLoaded', function() {
    const animatedElements = document.querySelectorAll('.service-card, .area-card');
    animatedElements.forEach(el => {
        observer.observe(el);
    });
});

// Phone number click tracking
document.querySelectorAll('a[href^="tel:"]').forEach(link => {
    link.addEventListener('click', function() {
        console.log('Phone call initiated: ' + this.href);
        // You can add analytics tracking here
    });
});

// WhatsApp click tracking
document.querySelectorAll('a[href*="wa.me"]').forEach(link => {
    link.addEventListener('click', function() {
        console.log('WhatsApp message initiated: ' + this.href);
        // You can add analytics tracking here
    });
});

// Create floating WhatsApp button
function createWhatsAppFloat() {
    const whatsappFloat = document.createElement('a');
    whatsappFloat.href = 'https://wa.me/971561309910?text=أحتاج خدمة طوارئ سيارات';
    whatsappFloat.className = 'whatsapp-float';
    whatsappFloat.target = '_blank';
    whatsappFloat.innerHTML = '<i class="fab fa-whatsapp"></i>';
    whatsappFloat.title = 'راسلنا على الواتساب';
    document.body.appendChild(whatsappFloat);
}

// Initialize floating WhatsApp button
document.addEventListener('DOMContentLoaded', function() {
    createWhatsAppFloat();
});

// Mobile menu toggle (if needed)
function createMobileMenu() {
    const nav = document.querySelector('.nav');
    const menuToggle = document.createElement('button');
    menuToggle.className = 'menu-toggle';
    menuToggle.innerHTML = '<i class="fas fa-bars"></i>';
    menuToggle.style.display = 'none';
    
    // Add CSS for mobile menu
    const style = document.createElement('style');
    style.textContent = `
        @media (max-width: 768px) {
            .menu-toggle {
                display: block !important;
                background: none;
                border: none;
                color: white;
                font-size: 1.5rem;
                cursor: pointer;
            }
            
            .nav ul {
                display: none;
                position: absolute;
                top: 100%;
                right: 0;
                background: rgba(30, 60, 114, 0.95);
                backdrop-filter: blur(10px);
                width: 200px;
                box-shadow: 0 5px 15px rgba(0,0,0,0.1);
                border-radius: 10px;
                padding: 1rem;
            }
            
            .nav ul.active {
                display: flex;
                flex-direction: column;
            }
            
            .nav {
                position: relative;
            }
        }
    `;
    document.head.appendChild(style);
    
    // Insert menu toggle before nav
    nav.parentNode.insertBefore(menuToggle, nav);
    
    // Toggle menu
    menuToggle.addEventListener('click', function() {
        const navUl = nav.querySelector('ul');
        navUl.classList.toggle('active');
    });
}

// Initialize mobile menu
document.addEventListener('DOMContentLoaded', function() {
    createMobileMenu();
});

// Auto-update current year in footer
document.addEventListener('DOMContentLoaded', function() {
    const currentYear = new Date().getFullYear();
    const footerYear = document.querySelector('.footer-bottom p');
    if (footerYear) {
        footerYear.textContent = footerYear.textContent.replace('2025', currentYear);
    }
});

// Simple form validation for contact forms (to be used in subpages)
function validateContactForm(form) {
    const name = form.querySelector('[name="name"]');
    const phone = form.querySelector('[name="phone"]');
    const message = form.querySelector('[name="message"]');
    
    let isValid = true;
    
    if (name && !name.value.trim()) {
        showError(name, 'الرجاء إدخال الاسم');
        isValid = false;
    }
    
    if (phone && !phone.value.trim()) {
        showError(phone, 'الرجاء إدخال رقم الهاتف');
        isValid = false;
    } else if (phone && !/^[0-9+\-\s()]{10,}$/.test(phone.value)) {
        showError(phone, 'الرجاء إدخال رقم هاتف صحيح');
        isValid = false;
    }
    
    if (message && !message.value.trim()) {
        showError(message, 'الرجاء إدخال الرسالة');
        isValid = false;
    }
    
    return isValid;
}

function showError(field, message) {
    const errorDiv = document.createElement('div');
    errorDiv.className = 'error-message';
    errorDiv.style.color = '#ff6b35';
    errorDiv.style.fontSize = '0.9rem';
    errorDiv.style.marginTop = '0.5rem';
    errorDiv.textContent = message;
    
    // Remove existing error message
    const existingError = field.parentNode.querySelector('.error-message');
    if (existingError) {
        existingError.remove();
    }
    
    // Add new error message
    field.parentNode.appendChild(errorDiv);
    field.style.borderColor = '#ff6b35';
    
    // Remove error on input
    field.addEventListener('input', function() {
        errorDiv.remove();
        field.style.borderColor = '';
    }, { once: true });
}

// Emergency call function
function emergencyCall() {
    const userConfirm = confirm('هل تريد الاتصال الآن للحصول على خدمة طوارئ؟');
    if (userConfirm) {
        window.location.href = 'tel:0561309910';
    }
}

// Page loading animation
document.addEventListener('DOMContentLoaded', function() {
    document.body.style.opacity = '0';
    document.body.style.transition = 'opacity 0.5s ease-in';
    
    window.addEventListener('load', function() {
        document.body.style.opacity = '1';
    });
});