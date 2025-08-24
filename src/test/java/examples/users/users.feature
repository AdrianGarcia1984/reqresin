#language:es
Característica: realizar la prueba de la api reqres.in realizando las operaciones CRUD
  yo como usuario
  quiero realizar pruebas de la api reqres.in
  para validar las operaciones CRUD de los usuarios

  Antecedentes:
    * url 'https://reqres.in/api/'
    * configure headers = { x-api-key: 'reqres-free-v1' }

  Escenario: Listar Usuarios
    Dado path 'users'
    Cuando method get
    Entonces status 200

    * def first = response.data[0]

    Dado path 'users', first.id
    Cuando method get
    Entonces status 200

  Escenario: Crear un Nuevo Usuario
    * def user =
      """
      {
  "email": "george.bluth@reqres.in",
  "password": "123456"
      }
      """

    Dado path 'register'
    Y request user
    Cuando method post
    Entonces status 200

    * def id = response.id
    * print 'created id is: ', id
    * def token = response.token
    * print 'created token is: ', token


  Escenario: Actualizar un Usuario Existente
    * def id = "2"
    * def userupdate =
      """
      {
   "name": "morpheus",
    "job": "zion resident"
      }
      """

    Dado path 'users',id
    Y request userupdate
    Cuando method put
    Entonces status 200

  Escenario: Eliminar un Usuario Existente
    * def id = "2"

    Dado path 'users',id
    Cuando method delete
    Entonces status 204