<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css" />
</head>
<body>

    <h1>Your cart</h1>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    
    <c:if test="${cart.items.size() == 0}">
        <p>Your cart is empty.</p>
    </c:if>

    <c:if test="${cart.items.size() > 0}">
        <table>
            <tr>
                <th>Quantity</th>
                <th>Description</th>
                <th>Price</th>
                <th>Amount</th>
                <th></th>
            </tr>
            <c:forEach var="item" items="${cart.items}">
                <tr>
                    <td>
                        <form action="CartServlet" method="post">
                            <input type="hidden" name="action" value="cart" />
                            <input type="hidden" name="productCode" value="<c:out value='${item.product.code}'/>">
                            <input type=text size="2" name="quantity" value="<c:out value='${item.quantity}'/>">
                            <input type="hidden" name="fromCart" value="Update">
                            <input type="submit" value="Update">
                        </form>
                    </td>
                    <td><c:out value='${item.product.description}' /></td>
                    <td>${item.product.priceCurrencyFormat}</td>
                    <td>${item.totalCurrencyFormat}</td>
                    <td>
                        <form action="CartServlet" method="post">
                            <input type="hidden" name="action" value="cart" />
                            <input type="hidden" name="productCode" value="<c:out value='${item.product.code}'/>">
                            <input type="hidden" name="quantity" value="0">
                            <input type="submit" value="Remove">
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>

        <p>
            <b>To change the quantity</b>, enter the new quantity and click on the Update button.
        </p>
    </c:if>

    <form action="CartServlet" method="post">
        <input type="hidden" name="action" value="shop">
        <input type="submit" value="Continue Shopping">
    </form>

    <form action="CartServlet" method="post">
        <input type="hidden" name="action" value="checkout">
        <input type="submit" value="Checkout">
    </form>

</body>
</html>