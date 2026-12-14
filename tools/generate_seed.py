"""Generates data/seed.sql deterministically. Only needed if you want to change the sample data.

    python tools/generate_seed.py
"""
import random
from datetime import date, timedelta
from pathlib import Path

random.seed(2026)

def q(v):
    if v is None:
        return "NULL"
    if isinstance(v, (int, float)):
        return str(v)
    return "'" + str(v).replace("'", "''") + "'"

def insert(table, cols, rows):
    out = [f"INSERT INTO {table} ({', '.join(cols)}) VALUES"]
    out.append(",\n".join("  (" + ", ".join(q(v) for v in r) + ")" for r in rows) + ";\n")
    return "\n".join(out)

def rand_date(start, end):
    return start + timedelta(days=random.randint(0, (end - start).days))

# ---- departments ----
departments = [
    (1, "Executive", "Kolkata"), (2, "Engineering", "Bengaluru"), (3, "Sales", "Mumbai"),
    (4, "Marketing", "Delhi"), (5, "HR", "Kolkata"), (6, "Finance", "Mumbai"),
    (7, "Support", "Pune"), (8, "Research", "Bengaluru"),   # Research has no employees on purpose
]

# ---- employees: (emp_id, name, dept, manager, salary, hire_date) ----
employees = [
    (1, "Ananya Sen", 1, None, 300000, "2015-01-10"),
    (2, "Rohit Verma", 2, 1, 220000, "2016-03-14"),
    (3, "Priya Nair", 3, 1, 200000, "2016-06-01"),
    (4, "Kabir Shah", 4, 1, 180000, "2017-02-20"),
    (5, "Meera Das", 5, 1, 170000, "2017-08-05"),
    (6, "Arjun Rao", 6, 1, 190000, "2016-11-11"),
    (7, "Sneha Iyer", 7, 1, 160000, "2018-01-15"),
    (8, "Vikram Singh", 2, 2, 150000, "2018-04-02"),
    (9, "Isha Gupta", 2, 2, 145000, "2018-09-17"),
    (10, "Dev Malhotra", 2, 2, 120000, "2019-05-23"),
    (11, "Tanvi Joshi", 2, 8, 110000, "2020-01-06"),
    (12, "Nikhil Bose", 2, 8, 105000, "2021-07-19"),
    (13, "Pooja Menon", 2, 9, 95000, "2022-02-14"),
    (14, "Rahul Khanna", 3, 3, 120000, "2018-10-01"),
    (15, "Divya Pillai", 3, 3, 115000, "2019-03-12"),
    (16, "Sameer Ali", 3, 14, 80000, "2020-08-24"),
    (17, "Neha Kulkarni", 3, 14, 78000, "2021-04-05"),
    (18, "Aditya Roy", 3, 15, 72000, "2022-06-30"),
    (19, "Ritika Saha", 4, 4, 100000, "2019-07-08"),
    (20, "Yash Patel", 4, 4, 90000, "2020-11-16"),
    (21, "Kavya Reddy", 4, 19, 70000, "2022-01-10"),
    (22, "Manish Tiwari", 5, 5, 85000, "2019-02-25"),
    (23, "Shreya Ghosh", 5, 22, 65000, "2021-09-13"),
    (24, "Harsh Jain", 6, 6, 110000, "2018-12-03"),
    (25, "Anjali Mishra", 6, 24, 88000, "2020-05-18"),
    (26, "Pranav Desai", 6, 24, 82000, "2021-10-27"),
    (27, "Lakshmi Naidu", 7, 7, 75000, "2019-09-09"),
    (28, "Sourav Dutta", 7, 27, 55000, "2021-03-22"),
    (29, "Trisha Banerjee", 7, 27, 54000, "2022-08-08"),
    (30, "Omkar Kale", 7, 27, 52000, "2023-04-17"),
]

# ---- customers ----
first = ["Aarav","Vivaan","Aditi","Diya","Ishaan","Kiara","Reyansh","Saanvi","Arnav","Myra",
         "Kabir","Anika","Zoya","Rudra","Navya","Ayaan","Tara","Dhruv","Riya","Samar",
         "Pari","Veer","Ira","Krish","Mahi","Neel","Sia","Yuvan","Aanya","Om"]
last = ["Sharma","Mukherjee","Chatterjee","Kapoor","Mehta","Bhatt","Sinha","Nair","Chopra","Agarwal"]
cities = ["Kolkata","Mumbai","Delhi","Bengaluru","Pune","Chennai","Hyderabad","Jaipur"]
customers = []
used = set()
for cid in range(1, 41):
    while True:
        name = f"{random.choice(first)} {random.choice(last)}"
        if name not in used:
            used.add(name)
            break
    email = name.lower().replace(" ", ".") + "@example.com"
    # a few customers have no city recorded, to practise NULL handling
    city = None if cid % 11 == 0 else random.choice(cities)
    customers.append((cid, name, email, city, rand_date(date(2023, 1, 1), date(2024, 6, 30)).isoformat()))

# ---- products ----
catalog = [
    ("Wireless Mouse","Electronics",799.0),("Mechanical Keyboard","Electronics",3499.0),
    ("USB-C Hub","Electronics",1799.0),("Bluetooth Speaker","Electronics",2499.0),
    ("Noise Cancelling Headphones","Electronics",8999.0),("Webcam HD","Electronics",2199.0),
    ("Python Crash Course","Books",599.0),("Clean Code","Books",849.0),
    ("Database Systems","Books",1250.0),("Algorithms Unlocked","Books",699.0),
    ("Cotton T-Shirt","Clothing",499.0),("Denim Jacket","Clothing",2299.0),
    ("Running Shoes","Clothing",3299.0),("Hoodie","Clothing",1499.0),
    ("Steel Water Bottle","Home",649.0),("Desk Lamp","Home",1199.0),
    ("Ceramic Mug Set","Home",899.0),("Yoga Mat","Sports",999.0),
    ("Badminton Racket","Sports",1899.0),("Football","Sports",799.0),
    ("Dumbbell Set","Sports",2799.0),("Notebook Pack","Stationery",299.0),
    ("Gel Pen Set","Stationery",199.0),("Backpack","Accessories",1799.0),
    ("Smart Watch","Electronics",6999.0),
]
products = [(i + 1, n, c, p, random.randint(0, 120)) for i, (n, c, p) in enumerate(catalog)]
products[22] = (23, "Gel Pen Set", "Stationery", 199.0, 0)   # one out-of-stock product

# ---- orders and items ----
statuses = ["placed", "shipped", "delivered", "delivered", "delivered", "cancelled"]
orders, items = [], []
item_id = 1
# customers 36..40 never order, to practise LEFT JOIN / anti-joins
for oid in range(1, 181):
    cid = random.randint(1, 35)
    odate = rand_date(date(2024, 1, 1), date(2025, 12, 31))
    orders.append((oid, cid, odate.isoformat(), random.choice(statuses)))
    for pid in random.sample(range(1, 25), random.randint(1, 4)):   # product 25 is never sold
        price = next(p[3] for p in products if p[0] == pid)
        items.append((item_id, oid, pid, random.randint(1, 3), price))
        item_id += 1

parts = ["-- Sample data (generated by tools/generate_seed.py)\n",
         insert("departments", ["dept_id", "name", "location"], departments),
         insert("employees", ["emp_id", "name", "dept_id", "manager_id", "salary", "hire_date"], employees),
         insert("customers", ["customer_id", "name", "email", "city", "signup_date"], customers),
         insert("products", ["product_id", "name", "category", "price", "stock"], products),
         insert("orders", ["order_id", "customer_id", "order_date", "status"], orders),
         insert("order_items", ["order_item_id", "order_id", "product_id", "quantity", "unit_price"], items)]
out = Path(__file__).resolve().parent.parent / "data" / "seed.sql"
out.write_text("\n".join(parts), encoding="utf-8")
print(f"wrote {out}: {len(customers)} customers, {len(products)} products, "
      f"{len(orders)} orders, {len(items)} order items")
