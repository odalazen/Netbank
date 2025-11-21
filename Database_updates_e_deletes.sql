use netbank;
/*Para uma suposta manutenção, todas as contas passarão a ser do tipo "Cliente"*/

START TRANSACTION;
UPDATE Login 
SET tipo_usuario = "Cliente" WHERE tipo_usuario != "Cliente";
COMMIT;

/*O cliente Carlos pereira mudou seu e-mail*/
START TRANSACTION;
UPDATE Contato
SET email = "carlospereira2@gmail.com" WHERE id_pessoa = 3;
COMMIT; 

/*O cliente Lucas alterou sua senha*/
START TRANSACTION;
UPDATE login
SET senha_login = "l4c4as2321@!" WHERE id_pessoa = 1;
COMMIT;

/*O cliente João Ricardo cancelou seu investimento*/
DELETE FROM investimento WHERE id_conta = 5;

/*A cliente Ana Clara cancelou sua conta*/
/*O mais correto e elegante seria aplicar "ON DELETE CASCADE" nas tabelas quando criadas*/
DELETE FROM investimento WHERE id_conta = 8;
DELETE FROM transacao WHERE id_conta = 8;
DELETE FROM conta_bancaria WHERE id_conta = 8;

/*A cliente Ana Clara deletou suas informações completamente*/

DELETE FROM login WHERE id_pessoa = 8;
DELETE FROM fisica WHERE id_pessoa = 8;
DELETE FROM endereco WHERE id_pessoa = 8;
DELETE FROM contato WHERE id_pessoa = 8;
DELETE FROM pessoa WHERE id_pessoa = 8;
