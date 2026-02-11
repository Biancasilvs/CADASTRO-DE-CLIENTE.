document.getElementById("cadastroForm").addEventListener("submit", function(e){
    e.preventDefault();
    const nome = document.getElementById("nome").value;
    const cpf = document.getElementById("cpf").value;
    const endereço = document.getElementById("endereço").value;
    const telefone = document.getElementById("telefone").value;
    const plano = document.getElementById("plano").value;
    const instalação = document.getElementById("instalação").value;
    
    const contrato = `CONTRATO DE PRESTAÇÃO DE SERVIÇOS DE INTERNET
cliente: ${nome}
cpf: ${cpf}
endereço: ${endereço}
telefone: ${telefone}
plano: ${plano}
data da instalação: ${instalação}
pagamento: pix mensal 
ao proseguir, o cliente concorda com os termos de SERVIÇOS`;
    
    document.getElementById("resultado").innerHTML = 
    "<h3>Cadastro realizado com sucesso!</h3>" +
    "<p><strong>Planos:</strong> " + plano + "</p>";
CREATE TABLE planos(id INT AUTO_INCREMENT PRIMARY KEL,
nome varchar(100)NOT NULL,
velocidade VARCHART(50)NOT NULL,
valor DECIMAL(10,02)NOT NUUL,
descrição TEXT,
ativo BOOLEAN DEFAULT TRUE,
created_at TIMESTAMP DEFAULT CORRENT_TIMESTAMP
);
CREATE TABLE clientes(
    id INT AUTO_INCREMENT PRIMARY KEL,
    nome VANCHAR(50) NOT NULL,
    cpf VANCHAR(14) NOT NULL UNIQUE,
    telefone VANCHAR(20) NOT NULL,
    email VANCHAR(150),
    endereço VANCHAR (255) NOT NULL,
    plano_id INT NOT NULL,
status ENUM('ativo','pendente','cancelado')DEFAULT 'pendente',
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FORREING KEY(plano_id) REFERENCES planos(id)};

CREATE TABLE agendamento (id INT AUTO_INCREMENT PRIMARY KEY,
cliente_id INT NOT NULL,
data_instalação DATE NOT NULL,
horario TIME NOT NULL,
STATUS ENUM('agendado','realizado','cancelado')DEFAULT 'agendado',
FOREIGN KEY(planos_id) REFERENCES planos(id)};

CREATE TABLE pagamentos(id INT AUTO_INCREMENT PRIMARY KEY,
clientes_id INT NOT NULL,
valor DECIMAL(10,02) NOT NULL,
metodo ENUM('PIX') DEFAULT 'PIX',
status ENAUM('pendente','pago,'cancelado')DEFAULT'pendente',
chave_pix VANCHAR(255),
comprovante VANCHAR(255),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(clientes_id)REFERENCES clientes (id);

CREATE TABLE contratos{id INT AUTO_INCREMENT PRIMARY KEY,
clientes_id INT NOT NULL,
numero_contrato VANCHAR(50) UNIQUE NOT NULL,
data_inicio DATE NOT NULL,
data_fim DATE,
aceite BOOLEAN DEFAULT FALSE,
arquivo_pdf VANCHAR(255),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(clientes_id) REFERENCES clientes(id)
)};
))