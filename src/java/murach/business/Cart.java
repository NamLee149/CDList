/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package murach.business;

import java.io.Serializable;
import java.util.ArrayList;

public class Cart implements Serializable{
    private ArrayList<LineItem> items;
    
    public Cart(){
        items = new ArrayList<LineItem>();
    }
    
    public ArrayList<LineItem> getItems(){
        return items;
    }
    
    public void addItem(LineItem item){
        String code = item.getProduct().getCode();
        int quantity = item.getQuantity();
        for(int i = 0 ; i < items.size() ; i++){
            LineItem lineItem = items.get(i);
            if (lineItem.getProduct().getCode().equals(code)){
                int newQuantity = lineItem.getQuantity() + quantity;
                lineItem.setQuantity(newQuantity);
//                  lineItem.setQuantity(quantity);
                return;
            }
        }
        items.add(item);
    }
    
    public void updateItem(LineItem item) {
    String code = item.getProduct().getCode();
    int quantity = item.getQuantity();
    for (int i = 0; i < items.size(); i++) {
        LineItem lineItem = items.get(i);
        if (lineItem.getProduct().getCode().equals(code)) {
            lineItem.setQuantity(quantity); // ✅ gán thẳng, không cộng dồn
            return;
        }
    }
}
    
    public void removeItem(LineItem item){
        String code = item.getProduct().getCode();
        for(int i = 0 ; i < items.size() ; i++){
            LineItem lineItem = items.get(i);
            if (lineItem.getProduct().getCode().equals(code)){
                items.remove(i);
            }
        }
    }
    
}
