

class inventory:
     def __init__(self):
        self.product = []

     def add_product(self,id,name,price,quantity):
         for item in self.product:
             if item["name"] == name:
                 item["quantity"] += quantity
                 return 
             
         self.product.append({
                "id":id,
                "name": name,
                "price": price,
                "quantity": quantity 
            })
         
     def remove_product(self,name):
         for product in self.products:
             if product["name"] == name:
                 self.items.remove(product)
                 return
     
     def get_inventory_value(self):
         total = 0
         for item in self.products:
             total += item["price"] * item["quantity"]
         return total
    
    
     def __str__(self):
        lines=[""]
        for item in self.product:
            total_price=item["price"]*item["quantity"]
            lines.append(
            f" ({item ['name']} X {item['quantity']} {item['price']:.2f} = {total_price:.2f}"
                )
        return "\n".join(lines)

inven = inventory()
inven.add_product(1,"keyboard",1200,10)

print(f"Total: ${inven.get_inventory_value}")

print(inven)






     
     
    


                      
    

