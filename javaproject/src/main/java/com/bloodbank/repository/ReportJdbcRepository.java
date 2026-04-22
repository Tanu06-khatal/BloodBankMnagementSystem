package com.bloodbank.repository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

/**
 * MANTADORY requirement: Use JDBC PreparedStatement.
 */
@Repository
public class ReportJdbcRepository {

    @Autowired
    private DataSource dataSource;

    public List<Map<String, Object>> getSummaryReport() {
        List<Map<String, Object>> report = new ArrayList<>();
        // Query to get total stock, donors and patients per blood group
        String sql = "SELECT bg.blood_group, " +
                     "  COALESCE(s.units, 0) as stock_units, " +
                     "  COUNT(DISTINCT d.id) as total_donors, " +
                     "  COUNT(DISTINCT p.id) as total_patients " +
                     "FROM (SELECT DISTINCT blood_group FROM blood_stock) bg " +
                     "LEFT JOIN blood_stock s ON bg.blood_group = s.blood_group " +
                     "LEFT JOIN donors d ON bg.blood_group = d.blood_group " +
                     "LEFT JOIN patients p ON bg.blood_group = p.blood_group " +
                     "GROUP BY bg.blood_group, s.units";
                     
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
             
            while(rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("blood_group", rs.getString("blood_group"));
                row.put("stock_units", rs.getInt("stock_units"));
                row.put("total_donors", rs.getInt("total_donors"));
                row.put("total_patients", rs.getInt("total_patients"));
                report.add(row);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return report;
    }
}
