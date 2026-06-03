import mysql.connector
def get_db_connection():
    connection = mysql.connector.connect(
        host = 'gateway01.ap-southeast-1.prod.aws.tidbcloud.com',
        user = 'mhe2FAmsqjX7SqP.root',
        password = '5uQQLyu4YhAOWvz0',
        database = 'student_task_manager9',
        port = 4000
    )
    return connection


# import mysql.connector

# def get_db_connection():
#     connection = mysql.connector.connect(
#         host = 'localhost',
#         user = 'root',
#         password = 'krutika@123',
#         database = 'student_task_manager9'
#     )
#     return connection