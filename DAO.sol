// SPDX-License-Identifier: MIT

pragma solidity 0.8.20;


contract DAO {

// ¿Qué vamos a medir?

uint public contador; 
uint public contadorPropuestas;

struct Registro {
    uint id;
    string nombre;
    address wallet;
    string rol;
    string responsable;
    uint fecha; // timestamp
}

// Base de datos

mapping(uint => Registro) public registros;

struct Propuesta {
    uint id;
    uint idRegistro;
    string titulo;
    string descripcion;
    uint fecha;
}

mapping(uint => Propuesta) public propuestas;


event RegistroCreado(uint id, string nombre, address wallet);
event PropuestaCreada(uint id, uint idRegistro);

// funcion formulario 

function CrearRegistro(
    string memory _nombre,
    address _wallet,
    string memory _rol, 
    string memory _responsable
) public {
    contador ++;

    registros[contador] = Registro({
        id: contador, 
        nombre: _nombre,
        wallet: _wallet,
        rol: _rol,
        responsable: _responsable,
        fecha: block.timestamp
    });

    emit RegistroCreado(contador, _nombre, msg.sender);
}

// Consultar registro

function verRegistro(uint _id) public view returns (Registro memory) {
return registros[_id];
}

function totalRegistros() public view returns (uint) {
    return contador;
}

// Miembros

// Propuestas

function CrearPropuesta(
    uint _idRegistro,
    string memory _titulo,
    string memory _descripcion
) public {

    // Validacion 

    require(_idRegistro > 0 && _idRegistro <= contador, "Registro no existe");

    contadorPropuestas ++;

    propuestas[contadorPropuestas] = Propuesta({
        id: contadorPropuestas,
        idRegistro: _idRegistro,
        titulo: _titulo,
        descripcion: _descripcion,
        fecha: block.timestamp
    });

    emit PropuestaCreada(contadorPropuestas, _idRegistro);
}

// Hitos

// Votación

struct Votacion {
    uint idPropuesta;
    uint votosSi;
    uint votosNo;
}

mapping(uint => Votacion) public votaciones;

mapping(uint => mapping(address => bool)) public yaVoto;

// ¿Que funciones le vamos a dar a la información?

function votar(uint _idPropuesta, bool _voto) public {
    require(_idPropuesta > 0 && _idPropuesta <= contadorPropuestas, "Propuesta no existe");
    require(!yaVoto[_idPropuesta][msg.sender], "Ya votaste");

    // Registrar voto

    if(_voto) {
        votaciones[_idPropuesta].votosSi++;
    } else {
        votaciones[_idPropuesta].votosNo++;
    }

    yaVoto[_idPropuesta][msg.sender] = true;
}

// ¿Qué votaciones vamos a generar?

// ¿A quienes les vamos a dar mayor o menor control?


// ¿Cómo vamos a definir las reglas de gobernanza?

}
