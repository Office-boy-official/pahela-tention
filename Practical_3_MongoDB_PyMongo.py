import pymongo

client = pymongo.MongoClient("mongodb://localhost:27017/")

client.server_info()

db = client["bigdata_practical"]

collection = db["students"]

collection.delete_many({})

print("MongoDB connected successfully")

print("Available databases:")
print(client.list_database_names())

students = [
    {
        "roll_no": 1,
        "name": "Suraj",
        "course": "MSc IT",
        "subject": "Big Data Analytics",
        "city": "Mumbai",
        "marks": 85
    },
    {
        "roll_no": 2,
        "name": "Amit",
        "course": "MSc IT",
        "subject": "Big Data Analytics",
        "city": "Thane",
        "marks": 78
    },
    {
        "roll_no": 3,
        "name": "Rahul",
        "course": "MSc IT",
        "subject": "Big Data Analytics",
        "city": "Pune",
        "marks": 88
    },
    {
        "roll_no": 4,
        "name": "Priya",
        "course": "MSc IT",
        "subject": "Big Data Analytics",
        "city": "Mumbai",
        "marks": 92
    },
    {
        "roll_no": 5,
        "name": "Neha",
        "course": "MSc IT",
        "subject": "Big Data Analytics",
        "city": "Nashik",
        "marks": 81
    }
]

collection.insert_many(students)

print("Student records inserted successfully")

print("Collections in database:")
print(db.list_collection_names())

print("All student records:")

for student in collection.find():
    print(student)

print("Search student where city is Mumbai:")

for student in collection.find({"city": "Mumbai"}):
    print(student)

collection.update_one(
    {"name": "Suraj"},
    {"$set": {"marks": 95}}
)

print("Record updated successfully")

print("Suraj record after update:")
print(collection.find_one({"name": "Suraj"}))

collection.delete_one({"name": "Neha"})

print("One record deleted successfully")

print("Final student records:")

for student in collection.find():
    print(student)

print("Practical 3 completed successfully")