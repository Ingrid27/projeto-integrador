/****** QUERY PARA CARDÁPIO VALOR SOLICITADO *****************/

---> LIMITE SOLICITADO
select
	coalesce(
		(
			select
				concat('R$ ', replace(replace(replace(valor, 'R$', ''), '.', ''), ',', '.')::decimal)
			from
				consulta_cardapio_documento ccd
			where
				consulta_id = 199065--<%CONSULTA_ID%>
				and chave = 'Valor solicitado'
		),
		'Aguardando Preenchimento'
	)

	

/*
********************************** CRIEI DOIS ITENS DE CARDÁPIO (470, 471)
********************************** CRIEI DOIS GRUPOS (25809, 25810)
 */

--CARDÁPIOS CRIADOS 
select * from cardapio c where c.id in (470, 471, 372)


--GRUPO RELACIONADO AS TELAS DO PRODUTO 
select * from grupo_tela gt where tela_id in (1419, 1420) and grupo_id in (15690, 25809 , 25810)


--RELACIONO O CARDÁPIO COM O GRUPO 25809(PJ) 
select * from cardapio_grupo cg where grupo_id in (25809, 25810)














