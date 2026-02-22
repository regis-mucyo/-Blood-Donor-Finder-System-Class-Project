package com.bloodfinder.dao;

import com.bloodfinder.model.DonorSearchResult;
import com.bloodfinder.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SearchDAO {

    public List<DonorSearchResult> findDonors(int bloodGroupId, int districtId) {
        List<DonorSearchResult> results = new ArrayList<>();

        String query = "SELECT u.full_name, u.email, dp.phone_number, bg.group_name, d.district_name " +
                "FROM users u " +
                "JOIN donor_profiles dp ON u.user_id = dp.user_id " +
                "JOIN blood_groups bg ON dp.blood_group_id = bg.blood_group_id " +
                "JOIN districts d ON dp.district_id = d.district_id " +
                "WHERE dp.blood_group_id = ? AND dp.district_id = ? AND dp.is_available = TRUE";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setInt(1, bloodGroupId);
            preparedStatement.setInt(2, districtId);

            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                DonorSearchResult donor = new DonorSearchResult();
                donor.setFullName(resultSet.getString("full_name"));
                donor.setEmail(resultSet.getString("email"));
                donor.setPhoneNumber(resultSet.getString("phone_number"));
                donor.setBloodGroup(resultSet.getString("group_name"));
                donor.setDistrict(resultSet.getString("district_name"));

                results.add(donor);
            }
        } catch (SQLException e) {
            System.out.println("Error searching for donors.");
            e.printStackTrace();
        }
        return results;
    }
}