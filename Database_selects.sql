use netbank;
/*Conta qual é o total de pessoas jurídicas*/
SELECT COUNT(*) as total FROM Pessoa p INNER JOIN Juridica j ON p.id_pessoa = j.id_pessoa;

/*Conta qual é o total de pessoas físicas*/
SELECT COUNT(*) as total FROM Pessoa p INNER JOIN Fisica j ON p.id_pessoa = j.id_pessoa;

/*Retorna pessoas que investiram na poupança*/
SELECT c.id_conta, i.valor, i.nome_investimento FROM Conta_Bancaria c JOIN Investimento i ON c.id_conta = i.id_conta
WHERE nome_investimento = "Poupança"
ORDER BY valor DESC;

/*Retorna quantos clientes há em são paulo*/
SELECT COUNT(e.cidade) as quantidade, l.tipo_usuario as tipo, e.cidade FROM Endereco e JOIN Login l ON e.id_pessoa = l.id_pessoa
WHERE cidade = "São Paulo" AND tipo_usuario = "Cliente";

/*Seleciona Contas bancarias de pessoas físicas com mais de 30 anos*/
SELECT c.titular_conta, p.data_nascimento, TIMESTAMPDIFF(YEAR, p.data_nascimento, CURDATE()) AS idade FROM conta_bancaria c JOIN pessoa p ON c.id_pessoa = p.id_pessoa
WHERE tipo_conta = "Fisica" AND TIMESTAMPDIFF(YEAR, p.data_nascimento, CURDATE()) > 30;



