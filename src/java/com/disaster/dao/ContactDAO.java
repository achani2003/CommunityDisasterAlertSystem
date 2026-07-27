package com.disaster.dao;

import com.disaster.model.Contact;
import com.disaster.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ContactDAO {

    public boolean addContact(Contact contact) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO emergency_contacts "
                    + "(organization_name, contact_person, phone, email, district) "
                    + "VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, contact.getOrganizationName());
            ps.setString(2, contact.getContactPerson());
            ps.setString(3, contact.getPhone());
            ps.setString(4, contact.getEmail());
            ps.setString(5, contact.getDistrict());

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public List<Contact> getAllContacts() {

        List<Contact> contactList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM emergency_contacts ORDER BY contact_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Contact contact = new Contact();

                contact.setContactId(rs.getInt("contact_id"));
                contact.setOrganizationName(rs.getString("organization_name"));
                contact.setContactPerson(rs.getString("contact_person"));
                contact.setPhone(rs.getString("phone"));
                contact.setEmail(rs.getString("email"));
                contact.setDistrict(rs.getString("district"));
                contact.setCreatedAt(rs.getString("created_at"));

                contactList.add(contact);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return contactList;
    }

    public Contact getContactById(int contactId) {

        Contact contact = null;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM emergency_contacts WHERE contact_id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, contactId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                contact = new Contact();

                contact.setContactId(rs.getInt("contact_id"));
                contact.setOrganizationName(rs.getString("organization_name"));
                contact.setContactPerson(rs.getString("contact_person"));
                contact.setPhone(rs.getString("phone"));
                contact.setEmail(rs.getString("email"));
                contact.setDistrict(rs.getString("district"));
                contact.setCreatedAt(rs.getString("created_at"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return contact;
    }

    public boolean updateContact(Contact contact) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE emergency_contacts SET "
                    + "organization_name=?, contact_person=?, phone=?, email=?, district=? "
                    + "WHERE contact_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, contact.getOrganizationName());
            ps.setString(2, contact.getContactPerson());
            ps.setString(3, contact.getPhone());
            ps.setString(4, contact.getEmail());
            ps.setString(5, contact.getDistrict());
            ps.setInt(6, contact.getContactId());

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public boolean deleteContact(int contactId) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM emergency_contacts WHERE contact_id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, contactId);

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}