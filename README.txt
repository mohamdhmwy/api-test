NOTE : in postman variable {{ url }} = http://127.0.0.1:8000/api

_________{{ Admin Endpoint }}________
1_
# register admin
# Method : post
# URL : http://127.0.0.1:8000/api/register-admin
# Body : [
    name => admin
    email => admin@gmail.com
    password => Admin123
    confirm-password => Admin123
]
#response : [

    "status": true,
    "message": "Admin registered successfully",
    "data": "39|9A1L2JDE7Pp0VH0yw5PS4zIZFZKVj0vERgA7203U8851f99a"
]
___________________________________
2_
# login admin
# Method : post
# URL : http://127.0.0.1:8000/api/login-admin
# Body : [
    email => admin@gmail.com
    password => Admin123
]
#response : [

    "status": true,
    "message": "Admin logged in successfully",
    "data": "41|ko1LOJvhXUPJkagdaqOW1VYto527Hp8hXTW4XoYg06ab6172"
]
___________________________________
3_
# view users list
# Method : get
# URL : http://127.0.0.1:8000/api/users-list-view
# Body : [

]
#response : [
    "status": true,
    "message": "Users list",
    "data": [ all  (role:user)]
]
___________________________________
4_
# update users list
# Method : post
# URL : http://127.0.0.1:8000/api/users-list-update/{user_id}
# Body : [
    name => ...
    email => ...
    password => ...
    confirm-password => ...
]
#response : [
    "status": true,
    "message": "User updated successfully",
    "data": {
        "id": ...,
        "name": "...",
        "email": "...",
    }
]
___________________________________
5_
# delete users list
# Method : post
# URL : http://127.0.0.1:8000/api/users-list-delete/{user_id}
# Body : [

]
#response : [
    "status": true,
    "message": "User deleted successfully"
]


_________{{ User Endpoint }}________

1_
# register users
# Method : post
# URL : http://127.0.0.1:8000/api/register-user
# Body : [
    name => user
    email => user@gmail.com
    password => User1234
    confirm-password => User1234
]
#response : [
    "status": true,
    "message": "User registered successfully",
    "data": "42|2YBJmMWz2pRMuS2AJ8dvwuKraOs1v3oQAMuQ463J16251876"
]
___________________________________
2_
# login users
# Method : post
# URL : http://127.0.0.1:8000/api/login-user
# Body : [
    email => user@gmail.com
    password => User1234
]
#response : [
    "status": true,
    "message": "User logged in successfully",
    "data": "41|ko1LOJvhXUPJkagdaqOW1VYto527Hp8hXTW4XoYg06ab6172"
]

