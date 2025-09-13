<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CD List</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>
    <h1>CD list</h1>
    <table>
        <tr>
            <th>Description</th>
            <th class="price-col">Price</th>
            <th class="btn-col"></th>
        </tr>
        <tr>
            <td>86 (the band) - True Life Songs and Pictures</td>
            <td class="price-col">$14.95</td>
            <td class="btn-col">
                <form action="CartServlet" method="POST">
                    <input type="hidden" name="action" value="cart">
                    <input type="hidden" name="productCode" value="8601">
                    <input type="submit" value="Add To Cart">
                </form>
            </td>
        </tr>
        <tr>
            <td>Paddlefoot - The first CD</td>
            <td class="price-col">$12.95</td>
            <td class="btn-col">
                <form action="CartServlet" method="POST">
                    <input type="hidden" name="action" value="cart">
                    <input type="hidden" name="productCode" value="pf01">
                    <input type="submit" value="Add To Cart">
                </form>
            </td>
        </tr>
        <tr>
            <td>Paddlefoot - The second CD</td>
            <td class="price-col">$14.95</td>
            <td class="btn-col">
                <form action="CartServlet" method="POST">
                    <input type="hidden" name="action" value="cart">
                    <input type="hidden" name="productCode" value="pf02">
                    <input type="submit" value="Add To Cart">
                </form>
            </td>
        </tr>
        <tr>
            <td>Joe Rut - Genuine Wood Grained Finish</td>
            <td class="price-col">$14.95</td>
            <td class="btn-col">
                <form action="CartServlet" method="POST">
                    <input type="hidden" name="action" value="cart">
                    <input type="hidden" name="productCode" value="jr01">
                    <input type="submit" value="Add To Cart">
                </form>
            </td>
        </tr>
    </table>
</body>
</html>
