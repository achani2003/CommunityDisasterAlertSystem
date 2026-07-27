package com.disaster.dao;

import com.disaster.model.Report;
import com.disaster.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ReportDAO {

    public List<Report> getUserRoleReport() {

        List<Report> reportList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT role AS name, COUNT(*) AS count "
                    + "FROM users GROUP BY role";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Report report = new Report();
                report.setName(rs.getString("name"));
                report.setCount(rs.getInt("count"));
                reportList.add(report);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return reportList;
    }

    public List<Report> getAlertTypeReport() {

        List<Report> reportList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT disaster_type AS name, COUNT(*) AS count "
                    + "FROM disaster_alerts GROUP BY disaster_type";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Report report = new Report();
                report.setName(rs.getString("name"));
                report.setCount(rs.getInt("count"));
                reportList.add(report);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return reportList;
    }

    public List<Report> getIncidentStatusReport() {

        List<Report> reportList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT status AS name, COUNT(*) AS count "
                    + "FROM incident_reports GROUP BY status";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Report report = new Report();
                report.setName(rs.getString("name"));
                report.setCount(rs.getInt("count"));
                reportList.add(report);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return reportList;
    }
}