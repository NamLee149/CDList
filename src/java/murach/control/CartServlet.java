/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package murach.control;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

import murach.data.*;
import murach.business.*;
/**
 *
 * @author NHAT NAM
 */
public class CartServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
        //Đại diện serlvet để lấy thông tin từ nguồn khác , hoặc làm nguồn để người khác lấy thông tin
        ServletContext sc = getServletContext();
        
        String action = request.getParameter("action");
        if (action==null){
            action = "cart";
        }
        String url = "/index.jsp";
		if (action.equals("shop")) {
			url = "/index.jsp";
		} else if (action.equals("cart")) {
			String productCode = request.getParameter("productCode");
			String quantityString = request.getParameter("quantity");
                        String fromCart = request.getParameter("fromCart");

			HttpSession session = request.getSession();
			Cart cart = (Cart) session.getAttribute("cart");
			if (cart == null) {
				cart = new Cart();
			}

			int quantity;
                        
                        
			try {
				quantity = Integer.parseInt(quantityString);
				if (quantity < 0) {
					quantity = 1;
				}
			} catch (NumberFormatException e) {
				quantity = 1;
			}
                        
                        
                    
			String path = sc.getRealPath("/WEB-INF/products.txt");
			Product product = ProductIO.getProduct(productCode, path);

			LineItem lineItem = new LineItem();
			lineItem.setProduct(product);
			lineItem.setQuantity(quantity);
                        if ("Update".equals(fromCart)){
                            cart.updateItem(lineItem);
                        }else if (quantity > 0) {
                            cart.addItem(lineItem);

			} else if (quantity == 0) {
				cart.removeItem(lineItem);
			}
                        
			session.setAttribute("cart", cart);
			url = "/cart.jsp";
		} else if (action.equals("checkout")) {
			url = "/checkout.jsp";
		}
		sc.getRequestDispatcher(url).forward(request, response);

	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
		// TODO Auto-generated method stub
		doPost(request, response);
	}
}

   