package com.bloodfinder.dao;

import com.bloodfinder.model.DonorProfile;
import com.bloodfinder.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class ProfileDAO {

    public boolean saveOrUpdateProfile(DonorProfile profile) {
        boolean isSaved = false;

        String query = "INSERT INTO donor_profiles (user_id, blood_group_id, district_id, phone_number, is_available) " +
                "VALUES (?, ?, ?, ?, ?) " +
                "ON CONFLICT (user_id) DO UPDATE SET " +
                "blood_group_id = EXCLUDED.blood_group_id, " +
                "district_id = EXCLUDED.district_id, " +
                "phone_number = EXCLUDED.phone_number, " +
                "is_available = EXCLUDED.is_available";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setInt(1, profile.getUserId());
            preparedStatement.setInt(2, profile.getBloodGroupId());
            preparedStatement.setInt(3, profile.getDistrictId());
            preparedStatement.setString(4, profile.getPhoneNumber());
            preparedStatement.setBoolean(5, profile.isAvailable());

            int result = preparedStatement.executeUpdate();
            if (result > 0) {
                isSaved = true;
            }
        } catch (SQLException e) {
            System.out.println("Error saving donor profile.");
            e.printStackTrace();
        }
        return isSaved;
    }
}