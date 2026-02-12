
1. *Liste o primeiro nome dos funcionários que têm salário superior a R$ 3.000,00.*
SELECT primeiro_nome
FROM funcionarios
WHERE salario > 3000.00;

2. *Mostre o total da folha de pagamento da empresa (somatório de todos os salários pagos).*
SELECT SUM(salario) AS total_folha_pagamento
FROM funcionarios;

3. *Quais as cidades dos funcionários dessa empresa? (sem repeti-las no resultado da consulta) Use agrupamento na consulta! Ordene o resultado numa ordem alfabética invertida.*
SELECT cidade
FROM funcionarios
GROUP BY cidade
ORDER BY cidade DESC;

4. *Mostre a quantidade de funcionários desta empresa da cidade de João Pessoa.*
SELECT COUNT(*) AS quantidade_funcionarios
FROM funcionarios
WHERE cidade = 'João Pessoa';

5. *Liste o primeiro nome do funcionário, o nome do departamento e a função de todos os funcionários.*
SELECT f.primeiro_nome, d.nome AS nome_departamento, f.funcao
FROM funcionarios f
JOIN departamentos d ON f.id_departamento = d.id;

6. *Mostre a quantidade de funcionários que nasceram nos anos 90 ('1990-01-01' a '1999-12-31').*
SELECT COUNT(*) AS quantidade_funcionarios
FROM funcionarios
WHERE data_nascimento BETWEEN '1990-01-01' AND '1999-12-31';

7. *Liste todos departamentos (nome do departamento) com seus respectivos gerentes (primeiro nome do gerente).*
SELECT d.nome AS nome_departamento, f.primeiro_nome AS nome_gerente
FROM departamentos d
JOIN funcionarios f ON d.id_gerente = f.id;


8. Liste o valor da folha de pagamento de cada departamento.
SELECT d.nome_departamento, SUM(f.salario) AS folha_pagamento
FROM departamentos d
JOIN funcionarios f ON d.id_departamento = f.id_departamento
GROUP BY d.nome_departamento;

9. Mostre o menor salário pago por cada departamento.
SELECT d.nome_departamento, MIN(f.salario) AS menor_salario
FROM departamentos d
JOIN funcionarios f ON d.id_departamento = f.id_departamento
GROUP BY d.nome_departamento;

10. Liste o primeiro e o último nome dos funcionários que não tenham segundo nome (suponha segundo nome nulo).
SELECT primeiro_nome, ultimo_nome
FROM funcionarios
WHERE segundo_nome IS NULL;

11. Liste todas as informações dos funcionários, ordenando-os do mais novo para o mais velho.
SELECT *
FROM funcionarios
ORDER BY data_nascimento DESC;

12. Liste quais funções existem em cada departamento (agrupamento, sem DISTINCT).
SELECT d.nome_departamento, f.funcao
FROM departamentos d
JOIN funcionarios f ON d.id_departamento = f.id_departamento
GROUP BY d.nome_departamento, f.funcao;

