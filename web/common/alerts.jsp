<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String successMessage =
            (String) session.getAttribute("successMessage");

    String errorMessage =
            (String) session.getAttribute("errorMessage");

    String warningMessage =
            (String) session.getAttribute("warningMessage");
%>

<% if(successMessage != null){ %>

<div class="alert-success">

    <%= successMessage %>

</div>

<%
    session.removeAttribute("successMessage");
%>

<% } %>

<% if(errorMessage != null){ %>

<div class="alert-danger">

    <%= errorMessage %>

</div>

<%
    session.removeAttribute("errorMessage");
%>

<% } %>

<% if(warningMessage != null){ %>

<div class="alert-warning">

    <%= warningMessage %>

</div>

<%
    session.removeAttribute("warningMessage");
%>

<% } %>