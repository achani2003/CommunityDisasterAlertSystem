// Community Disaster Alert System - Dashboard JavaScript

document.addEventListener("DOMContentLoaded", function () {

    console.log("Dashboard Loaded");

    highlightActiveMenu();

    updateDateTime();
    setInterval(updateDateTime, 1000);
});

// Highlight current sidebar menu
function highlightActiveMenu() {

    let currentPath = window.location.pathname;

    let menuLinks = document.querySelectorAll(".sidebar a");

    menuLinks.forEach(function (link) {

        if (currentPath.includes(link.getAttribute("href"))) {
            link.parentElement.classList.add("active");
        }
    });
}

// Show current date and time
function updateDateTime() {

    let dateTimeElement =
            document.getElementById("currentDateTime");

    if (dateTimeElement) {

        let now = new Date();

        dateTimeElement.innerHTML =
                now.toLocaleString();
    }
}

// Confirm before status update
function confirmStatusUpdate() {
    return confirm("Are you sure you want to update this status?");
}

// Confirm before deleting
function confirmDelete() {
    return confirm("Are you sure you want to delete this item?");
}

// Print report page
function printReport() {
    window.print();
}