import mysql.connector

def database():
    config = {
        'host': "127.0.0.1",
        'user': "root",
        'password': "soumyadip123",
    }
    con = mysql.connector.connect(**config)
    cursor = con.cursor()
    cursor.execute("CREATE DATABASE IF NOT EXISTS login_signup")
    cursor.execute("use login_signup")
    return [cursor,con]


def tables():
    a=database()
    cursor=a[0]
    con=a[1]
    cursor.execute("""
        CREATE table IF NOT EXISTS login_signup_ (
            gmail varchar(100) primary key,
            password varchar(100)
            ) 
    """)
    print("Database and table created successfully!")
    
    cursor.executemany('INSERT IGNORE into login_signup_(gmail,password)Values (%s, %s)',
        [("subha@gmail.com", "sontu123"),
        ("nondo@gmail.com", "nondo123")
        
        ]
    )
    con.commit()
    cursor.close()
    con.close()

def login():
    tables()
    gmail=input("Enter gmail:-")
    password_=input("Enter password:-")
    a=database()
    cursor=a[0]
    con=a[1]

    cursor.execute("SELECT password from login_signup_ where gmail=%s", (gmail,))
    result = cursor.fetchone()
    if result is None:print("Gmail not found.")
    elif password_==result[0]:print("Login successfully.")
    else:
        print("Worng password.")
        login()
    con.commit()
    cursor.close()
    con.close()

def signup():
    tables()
    gmail_=input("Enter gmail:-")
    password_=input("Enter password:-")
    a=database()
    cursor=a[0]
    con=a[1]

    cursor.execute("SELECT password from login_signup_ where gmail=%s", (gmail_,))
    result = cursor.fetchone()
    if result is None:
        print("signup process.")
        cursor.execute('INSERT IGNORE into login_signup_(gmail,password)Values (%s, %s)',
            (gmail_,password_)
            
        )
        print("Account created successfully.")
    elif password_==result[0]:print("Account exist in this gmail.Please enter a valid gmail.")
    else:
        print("Worng password.")
        login()
    cursor.close()
    con.close()



while True:
    print("1.Login\n2.Signup")
    n=input("Enter option:-")
    if n=="1":
        login()
        break
    elif n=="2":
        signup()
        break
    else:print("Please enter a valid input\n")












