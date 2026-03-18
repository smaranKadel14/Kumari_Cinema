<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Kumari_Cinema._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="text-center mb-5 mt-3">
        <h1 class="display-4 fw-bold" style="color: var(--primary);">System Dashboard</h1>
        <p class="lead text-muted">Welcome to the Kumari Cinema Administration Panel. Select a module below to begin managing data.</p>
    </div>

    <div class="row g-4">
        <!-- Movies Card -->
        <div class="col-md-4">
            <div class="card dash-card text-center">
                <div class="card-header">
                    Movie Management
                </div>
                <div class="card-body d-flex flex-column">
                    <p class="card-text text-muted mb-4">Add new movies, update details, or view the current catalog of films.</p>
                    <div class="mt-auto">
                        <a href="MovieDetails.aspx" class="btn btn-custom w-100">Manage Movies &raquo;</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Showtimes Card -->
        <div class="col-md-4">
            <div class="card dash-card text-center">
                <div class="card-header">
                    Showtimes
                </div>
                <div class="card-body d-flex flex-column">
                    <p class="card-text text-muted mb-4">Schedule movie screenings and allocate them to specific theater halls.</p>
                    <div class="mt-auto">
                        <a href="ShowtimeDetails.aspx" class="btn btn-custom w-100">Manage Showtimes &raquo;</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Theaters Card -->
        <div class="col-md-4">
            <div class="card dash-card text-center">
                <div class="card-header">
                    Theaters & Halls
                </div>
                <div class="card-body d-flex flex-column">
                    <p class="card-text text-muted mb-4">Maintain theater locations, seating capacities, and hall details.</p>
                    <div class="mt-auto">
                        <a href="TheaterCityHallDetails.aspx" class="btn btn-custom w-100">Manage Theaters &raquo;</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Tickets Card -->
        <div class="col-md-4">
            <div class="card dash-card text-center">
                <div class="card-header">
                    Ticket System
                </div>
                <div class="card-body d-flex flex-column">
                    <p class="card-text text-muted mb-4">Oversee ticket pricing, availability, and overall booking statuses.</p>
                    <div class="mt-auto">
                        <a href="TicketDetails.aspx" class="btn btn-custom w-100">Manage Tickets &raquo;</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Users Card -->
        <div class="col-md-4">
            <div class="card dash-card text-center">
                <div class="card-header">
                    User Directory
                </div>
                <div class="card-body d-flex flex-column">
                    <p class="card-text text-muted mb-4">Verify registered customers, check their details, and manage profiles.</p>
                    <div class="mt-auto">
                        <a href="UserDetails.aspx" class="btn btn-custom w-100">Manage Users &raquo;</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Complex Operations -->
        <div class="col-md-4">
            <div class="card dash-card text-center" style="border: 1px solid var(--secondary);">
                <div class="card-header" style="background-color: var(--secondary); color: white;">
                    Advanced Options
                </div>
                <div class="card-body d-flex flex-column">
                    <p class="card-text text-muted mb-4">Access complex reports like User Tickets and Occupancy details.</p>
                    <div class="mt-auto dropdown">
                        <button class="btn btn-accent w-100 dropdown-toggle" type="button" id="complexMenu" data-bs-toggle="dropdown" aria-expanded="false">
                            View Reports
                        </button>
                        <ul class="dropdown-menu w-100 text-center" aria-labelledby="complexMenu">
                            <li><a class="dropdown-item py-2" href="UserTicket.aspx">User Tickets</a></li>
                            <li><a class="dropdown-item py-2" href="TheaterCityHallMovie.aspx">Theater Movies</a></li>
                            <li><a class="dropdown-item py-2" href="MovieTheatherCityHallOccupancyPerformer.aspx">Occupancy Stats</a></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
