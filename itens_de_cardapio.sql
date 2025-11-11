select * from cardapio c 


select coalesce(
(select valor from consulta_parametros cp 
where consulta_id= 198881--<%CONSULTA_ID%>
and chave='Limite de Crédito PJ'
and alcada_id=101152),'Aguardando Preenchimento')



/*
********************************** CRIEI DOIS ITENS DE CARDÁPIO (466, 467)
********************************** CRIEI DOIS GRUPOS (25809, 25810)
 */

--GRUPO RELACIONADO AS TELAS DO PRODUTO 
select * from grupo_tela gt where tela_id in (1419, 1420) and grupo_id in (25809 , 25810)

