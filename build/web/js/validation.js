// =========================
// LOGIN VALIDATION
// =========================

function validateLogin() {

    let email =
            document.getElementById("email").value.trim();

    let password =
            document.getElementById("password").value.trim();

    if (email === "") {
        alert("Email is required.");
        return false;
    }

    if (password === "") {
        alert("Password is required.");
        return false;
    }

    return true;
}

// =========================
// REGISTER VALIDATION
// =========================

function validateRegister() {

    let fullName =
            document.getElementById("fullName").value.trim();

    let email =
            document.getElementById("email").value.trim();

    let password =
            document.getElementById("password").value.trim();

    let phone =
            document.getElementById("phone").value.trim();

    if (fullName === "") {
        alert("Full Name is required.");
        return false;
    }

    if (email === "") {
        alert("Email is required.");
        return false;
    }

    if (!validateEmail(email)) {
        alert("Enter a valid email address.");
        return false;
    }

    if (password.length < 6) {
        alert("Password must contain at least 6 characters.");
        return false;
    }

    if (phone === "") {
        alert("Phone number is required.");
        return false;
    }

    return true;
}

// =========================
// INCIDENT REPORT VALIDATION
// =========================

function validateIncident() {

    let title =
            document.getElementById("title").value.trim();

    let description =
            document.getElementById("description").value.trim();

    let location =
            document.getElementById("location").value.trim();

    if (title === "") {
        alert("Incident title is required.");
        return false;
    }

    if (description === "") {
        alert("Description is required.");
        return false;
    }

    if (location === "") {
        alert("Location is required.");
        return false;
    }

    return true;
}

// =========================
// ALERT VALIDATION
// =========================

function validateAlert() {

    let title =
            document.getElementById("title").value.trim();

    let description =
            document.getElementById("description").value.trim();

    let location =
            document.getElementById("location").value.trim();

    if (title === "") {
        alert("Alert title is required.");
        return false;
    }

    if (description === "") {
        alert("Description is required.");
        return false;
    }

    if (location === "") {
        alert("Location is required.");
        return false;
    }

    return true;
}

// =========================
// EMAIL VALIDATION
// =========================

function validateEmail(email) {

    let pattern =
            /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    return pattern.test(email);
}

// =========================
// PHONE VALIDATION
// =========================

function validatePhone(phone) {

    let pattern =
            /^[0-9]{10}$/;

    return pattern.test(phone);
}