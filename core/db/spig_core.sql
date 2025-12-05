create table clientes (
	id INTEGER auto_increment not NULL,
	nome VARCHAR(128),
	contato VARCHAR(128),
	cnpj_cpf VARCHAR(32),
	cep VARCHAR(8),
	logradouro VARCHAR(128),
	numero VARCHAR(8),
	complemento VARCHAR(32),
	bairro VARCHAR(64),
	municipio VARCHAR(64),
	uf VARCHAR(2),
	fone VARCHAR(16),
	  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

create table itens (
	id INTEGER auto_increment not NULL,
	nome VARCHAR(128),
	preco DECIMAL,
	grupo_id INTEGER,
	PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

create table grupos (
	id INTEGER auto_increment not NULL,
	nome VARCHAR(128),
	PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `grupos` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'COPIA'),(2,'IMPRESSAO'),(3,'ENCADERNACAO'),(4,'PLASTIFICACAO'),(5,'DIGITALIZACAO');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

create table orc_itens (
	id INTEGER auto_increment not NULL,
	orc_id INTEGER,
	ite_id INTEGER,
	qtd INTEGER,
	preco DECIMAL(13,2),
	PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;


create table orc(
	id INTEGER auto_increment not NULL,
	emissao datetime,
	cli_id INTEGER,
	atendente VARCHAR(32),
	vlr_itens DECIMAL(13,2),
	vlr_desco DECIMAL(13,2),
	PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

