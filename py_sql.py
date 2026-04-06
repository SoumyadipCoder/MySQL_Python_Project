import mysql.connector

config = {
    'host': "127.0.0.1",
    'user': "root",
    'password': "Sontu@123",
}

# Connect to MySQL server
con = mysql.connector.connect(**config)
cursor = con.cursor()

# ✅ Create Database
cursor.execute("CREATE DATABASE IF NOT EXISTS Library")

# ✅ Select Database (VERY IMPORTANT)
cursor.execute("USE Library")

# ✅ Create Table
cursor.execute("""
CREATE TABLE IF NOT EXISTS users (
    username VARCHAR(50) primary key,
    password VARCHAR(50) NOT NULL
)
""")

print("Database and table created successfully!")

# cursor.execute('Insert into users Values (%s, %s)',("subha@gmail.com", "sontu123"))


cursor.execute('select * from users')

for row in cursor:
    print(row)


# ✅ SAVE CHANGES
con.commit()

cursor.close()
con.close()



{(aksjn, ), }}{lasdnl,}}

result = (xjajb,) / None

if result == None:
    isinstancecreate 

pass = result[0]
