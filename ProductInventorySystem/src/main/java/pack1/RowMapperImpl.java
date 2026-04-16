package pack1;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

public class RowMapperImpl  implements RowMapper<Product>{

	@Override
	public Product mapRow(ResultSet rs, int rowNum) throws SQLException {
		 Product product = new Product();

		 product.setId(rs.getInt("id"));
	        product.setName(rs.getString("name"));   // 👈 FIXED
	        product.setPrice(rs.getDouble("price"));
	        product.setQuantity(rs.getInt("quantity")); 

	        return product;
	}

}
