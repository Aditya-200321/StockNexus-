package pack1;

import java.util.List;

import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;

public class ProductDAO {
	private JdbcTemplate jdbcTemplate;

	

	public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}
	 public int insert(Product product) {

	        String sql = "INSERT INTO productinfo(name,price,quantity) VALUES(?,?,?)";

	        return jdbcTemplate.update(sql,
	                product.getName(),
	                product.getPrice(),
	                product.getQuantity());
	    }
	 public int update(Product product) {

	        String sql = "UPDATE productinfo SET name=?,price=?,quantity=? WHERE id=?";

	        return jdbcTemplate.update(sql,
	                product.getName(),
	                product.getPrice(),
	                product.getQuantity(),
	                product.getId());
	    }
	 public int delete(int id) {

	        String sql = "DELETE FROM productinfo WHERE id=?";

	        return jdbcTemplate.update(sql, id);
	    }
	 public Product getProductById(int id) {

	        String sql = "SELECT * FROM productinfo WHERE id=?";

	        return jdbcTemplate.queryForObject(sql,
	                new RowMapperImpl(), id);
	    }
	   public List<Product> getAllProducts() {

	        String sql = "SELECT * FROM productinfo";

	        return jdbcTemplate.query(sql,
	                new RowMapperImpl());
	    }
	

}
