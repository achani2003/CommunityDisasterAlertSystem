// Community Disaster Alert System - Main JavaScript

document.addEventListener("DOMContentLoaded", function () {

    console.log("Community Disaster Alert System Loaded");

    // Auto-hide alert messages after 4 seconds
    const alerts = document.querySelectorAll(
        ".alert-success, .alert-danger, .alert-warning"
    );

    alerts.forEach(function (alert) {
        setTimeout(function () {
            alert.style.display = "none";
        }, 4000);
    });

    // Confirm delete actions
    const deleteButtons = document.querySelectorAll(".delete-btn");

    deleteButtons.forEach(function (button) {
        button.addEventListener("click", function (event) {
            const confirmDelete = confirm(
                "Are you sure you want to delete this record?"
            );

            if (!confirmDelete) {
                event.preventDefault();
            }
        });
    });
});

// Logout confirmation
function confirmLogout() {
    return confirm("Are you sure you want to logout?");
}

// Back button
function goBack() {
    window.history.back();
}