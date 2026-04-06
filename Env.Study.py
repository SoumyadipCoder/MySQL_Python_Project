import os
from dotenv import load_dotenv

load_dotenv()
a = os.getenv("Name")
b = os.getenv("Class")

print(a+"  "+b)
