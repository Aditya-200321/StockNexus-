package pack1;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class ProductController {

    @Autowired
    private ProductDAO dao;

    @RequestMapping(value = { "/", "/index" })
    public String home(Model model) {
        List<Product> list = dao.getAllProducts();
        model.addAttribute("list", list);
        return "index";
    }

    @RequestMapping("/productform")
    public String showForm(Model model) {
        model.addAttribute("product", new Product());
        return "add_product";
    }

    @RequestMapping(value = "/add", method = RequestMethod.POST)
    public String addProduct(@ModelAttribute("product") Product p) {
        dao.insert(p);
        return "redirect:/index";
    }

    // ✅ EDIT
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable("id") int id, Model model) {
        Product product = dao.getProductById(id);
        model.addAttribute("product", product);
        return "update_product";
    }

    @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String updateProduct(@ModelAttribute("product") Product p) {
        dao.update(p);
        return "redirect:/index";
    }
    // ✅ DELETE
    @GetMapping("/delete/{id}")
    public String deleteProduct(@PathVariable("id") int id) {
        dao.delete(id);
        return "redirect:/index";
    }
}