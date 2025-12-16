# User API Spec

## Get user

Endpoint : GET /api/users

Response Body (Success):

```json
{
  "data": [
    {
      "username": "farhan",
      "name": "Farhan Mahesa"
    }
  ]
}
```

Response Body (Failed)

```json
{
  "error": "500 Internal server error"
}
```

## Register user

Endpoint : POST /api/users

Request Body :

```json
{
  "username": "farhan",
  "password": "Rahasia",
  "name": "Farhan Mahesa",
  "position": "Web dev"
}
```

Response Body (Success):

```json
{
  "data": {
    "username": "farhan",
    "name": "Farhan Mahesa"
  }
}
```

Response Body (Failed)

```json
{
  "error": "User already registred"
}
```

## Login user

Request Body :

```json
{
  "username": "farhan",
  "password": "Rahasia"
}
```

Response Body (Success):

```json
{
  "data": {
    "username": "farhan",
    "name": "Farhan Mahesa",
    "token": "jwt-token"
  }
}
```

Response Body (Failed)

```json
{
  "error": "Username or password is wrong"
}
```
