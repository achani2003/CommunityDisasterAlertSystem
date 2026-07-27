package com.disaster.dao;

import com.disaster.model.Alert;
import com.disaster.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AlertDAO {

    public boolean addAlert(Alert alert) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO disaster_alerts "
                    + "(title, description, disaster_type, severity, location, created_by) "
                    + "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, alert.getTitle());
            ps.setString(2, alert.getDescription());
            ps.setString(3, alert.getDisasterType());
            ps.setString(4, alert.getSeverity());
            ps.setString(5, alert.getLocation());
            ps.setInt(6, alert.getCreatedBy());

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public List<Alert> getAllAlerts() {
        List<Alert> alertList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM disaster_alerts ORDER BY alert_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Alert alert = new Alert();

                alert.setAlertId(rs.getInt("alert_id"));
                alert.setTitle(rs.getString("title"));
                alert.setDescription(rs.getString("description"));
                alert.setDisasterType(rs.getString("disaster_type"));
                alert.setSeverity(rs.getString("severity"));
                alert.setLocation(rs.getString("location"));
                alert.setStatus(rs.getString("status"));
                alert.setCreatedBy(rs.getInt("created_by"));

                alertList.add(alert);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return alertList;
    }

    public Alert getAlertById(int alertId) {
        Alert alert = null;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM disaster_alerts WHERE alert_id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, alertId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                alert = new Alert();

                alert.setAlertId(rs.getInt("alert_id"));
                alert.setTitle(rs.getString("title"));
                alert.setDescription(rs.getString("description"));
                alert.setDisasterType(rs.getString("disaster_type"));
                alert.setSeverity(rs.getString("severity"));
                alert.setLocation(rs.getString("location"));
                alert.setStatus(rs.getString("status"));
                alert.setCreatedBy(rs.getInt("created_by"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return alert;
    }

    public boolean updateAlert(Alert alert) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE disaster_alerts "
                    + "SET title=?, description=?, disaster_type=?, severity=?, location=?, status=? "
                    + "WHERE alert_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, alert.getTitle());
            ps.setString(2, alert.getDescription());
            ps.setString(3, alert.getDisasterType());
            ps.setString(4, alert.getSeverity());
            ps.setString(5, alert.getLocation());
            ps.setString(6, alert.getStatus());
            ps.setInt(7, alert.getAlertId());

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public boolean deleteAlert(int alertId) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM disaster_alerts WHERE alert_id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, alertId);

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    public int getTotalAlerts() {

    int count = 0;

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT COUNT(*) FROM disaster_alerts";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            count = rs.getInt(1);
        }

        con.close();

    } catch (Exception e) {
        e.printStackTrace();
    }

    return count;
}
}
