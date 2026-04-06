# import os
# from dotenv import load_dotenv
import bcrypt

# load_dotenv()
# a = os.getenv("Name")
# b = os.getenv("Class")

# print(a+"  "+b)


# password = "Sontu@123"
# hashed = bcrypt.hashpw(password.encode(), bcrypt.gensalt())


# print("Hashed:", str(hashed))

print(bcrypt.kdf(b'$2b$12$8/Nb4j4g.i8MPzQOwflp..fXWiL5lL72KzTfkFY9I1eqXGXWMfYC.'))

# # Verify password
# if bcrypt.checkpw(password.encode(), hashed):
#     print("Password matched")
# else:
#     print("Wrong password")



