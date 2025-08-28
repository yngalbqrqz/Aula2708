<?php

$host = "localhost"; // Endereço do servidor (localhost para ambiente local)
$usuario = "root";   // Usuário do banco de dados
$senha = "";         // Senha do banco de dados (deixe vazio se não houver senha)
$banco = "sistema_login"; // Nome do banco de dados

conn = new mysqli($host, $usuario, $senha, $banco);

f ($conn->connect_error) {
    die("Falha na conexão: " . $conn->connect_error);
}

echo "Conexão bem-sucedida!";
?>