package com.disaster.dao;

import com.disaster.model.Shelter;
import com.disaster.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ShelterDAO {

    public boolean addShelter(Shelter shelter) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO shelters "
                    + "(shelter_name, address, district, capacity, available_space, contact_number) "
                    + "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, shelter.getShelterName());
            ps.setString(2, shelter.getAddress());
            ps.setString(3, shelter.getDistrict());
            ps.setInt(4, shelter.getCapacity());
            ps.setInt(5, shelter.getAvailableSpace());
            ps.setString(6, shelter.getContactNumber());

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public List<Shelter> getAllShelters() {

        List<Shelter> shelterList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM shelters ORDER BY shelter_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Shelter shelter = new Shelter();

                shelter.setShelterId(rs.getInt("shelter_id"));
                shelter.setShelterName(rs.getString("shelter_name"));
                shelter.setAddress(rs.getString("address"));
                shelter.setDistrict(rs.getString("district"));
                shelter.setCapacity(rs.getInt("capacity"));
                shelter.setAvailableSpace(rs.getInt("available_space"));
                shelter.setContactNumber(rs.getString("contact_number"));
                shelter.setCreatedAt(rs.getString("created_at"));

                shelterList.add(shelter);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return shelterList;
    }

    public Shelter getShelterById(int shelterId) {

        Shelter shelter = null;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM shelters WHERE shelter_id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, shelterId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                shelter = new Shelter();

                shelter.setShelterId(rs.getInt("shelter_id"));
                shelter.setShelterName(rs.getString("shelter_name"));
                shelter.setAddress(rs.getString("address"));
                shelter.setDistrict(rs.getString("district"));
                shelter.setCapacity(rs.getInt("capacity"));
                shelter.setAvailableSpace(rs.getInt("available_space"));
                shelter.setContactNumber(rs.getString("contact_number"));
                shelter.setCreatedAt(rs.getString("created_at"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return shelter;
    }

    public boolean updateShelter(Shelter shelter) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE shelters SET "
                    + "shelter_name=?, address=?, district=?, capacity=?, "
                    + "available_space=?, contact_number=? "
                    + "WHERE shelter_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, shelter.getShelterName());
            ps.setString(2, shelter.getAddress());
            ps.setString(3, shelter.getDistrict());
            ps.setInt(4, shelter.getCapacity());
            ps.setInt(5, shelter.getAvailableSpace());
            ps.setString(6, shelter.getContactNumber());
            ps.setInt(7, shelter.getShelterId());

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public boolean deleteShelter(int shelterId) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM shelters WHERE shelter_id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, shelterId);

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public int getTotalShelters() {

        int count = 0;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT COUNT(*) FROM shelters";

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