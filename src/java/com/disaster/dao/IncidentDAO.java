package com.disaster.dao;

import com.disaster.model.Incident;
import com.disaster.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class IncidentDAO {

    public boolean addIncident(Incident incident) {
        boolean status = false;

        String sql = "INSERT INTO incident_reports "
                + "(user_id, title, description, image_path, latitude, longitude, location, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, incident.getUserId());
            ps.setString(2, incident.getTitle());
            ps.setString(3, incident.getDescription());
            ps.setString(4, incident.getImagePath());
            ps.setDouble(5, incident.getLatitude());
            ps.setDouble(6, incident.getLongitude());
            ps.setString(7, incident.getLocation());
            ps.setString(8, incident.getStatus());

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public List<Incident> getAllIncidents() {
        List<Incident> incidentList = new ArrayList<>();

        String sql = "SELECT * FROM incident_reports ORDER BY report_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                incidentList.add(mapIncident(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return incidentList;
    }

    public List<Incident> getIncidentsByUserId(int userId) {
        List<Incident> incidentList = new ArrayList<>();

        String sql = "SELECT * FROM incident_reports WHERE user_id=? ORDER BY report_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    incidentList.add(mapIncident(rs));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return incidentList;
    }

    public boolean updateIncidentStatus(int reportId, String statusValue) {
        boolean status = false;

        String sql = "UPDATE incident_reports SET status=? WHERE report_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, statusValue);
            ps.setInt(2, reportId);

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public Incident getIncidentById(int reportId) {
        Incident incident = null;

        String sql = "SELECT * FROM incident_reports WHERE report_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reportId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    incident = mapIncident(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return incident;
    }

    public boolean deleteIncident(int reportId) {
        boolean status = false;

        String sql = "DELETE FROM incident_reports WHERE report_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reportId);

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public int countIncidentsByUserId(int userId) {
        int count = 0;

        String sql = "SELECT COUNT(*) FROM incident_reports WHERE user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    count = rs.getInt(1);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    public int countIncidentsByUserIdAndStatus(int userId, String statusValue) {
        int count = 0;

        String sql = "SELECT COUNT(*) FROM incident_reports WHERE user_id=? AND status=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setString(2, statusValue);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    count = rs.getInt(1);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    public int getTotalIncidents() {
        int count = 0;

        String sql = "SELECT COUNT(*) FROM incident_reports";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    private Incident mapIncident(ResultSet rs) throws Exception {
        Incident incident = new Incident();

        incident.setReportId(rs.getInt("report_id"));
        incident.setUserId(rs.getInt("user_id"));
        incident.setTitle(rs.getString("title"));
        incident.setDescription(rs.getString("description"));
        incident.setImagePath(rs.getString("image_path"));
        incident.setLatitude(rs.getDouble("latitude"));
        incident.setLongitude(rs.getDouble("longitude"));
        incident.setLocation(rs.getString("location"));
        incident.setStatus(rs.getString("status"));
        incident.setReportDate(rs.getString("report_date"));

        return incident;
    }
}