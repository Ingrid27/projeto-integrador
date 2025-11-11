/****** QUERY PARA CARDÁPIO VALOR SOLICITADO *****************/

---> LIMITE SUGERIDO

select
	coalesce(
		(
			select 
				case 
					when (select retorna_valor_risco(<%CONSULTA_ID%>, 373)) = 'Risco Alto' 
					then (
						select
							concat('R$ ', ((replace(replace(replace(valor, 'R$', ''), '.', ''), ',', '.')::decimal)*0.8))
						from
							consulta_cardapio_documento ccd
						where
							consulta_id = <%CONSULTA_ID%>
							and chave = 'Valor solicitado'
					) 
					when (select retorna_valor_risco(<%CONSULTA_ID%>, 373)) = 'Risco Médio' 
					then (
						select
							concat('R$ ', ((replace(replace(replace(valor, 'R$', ''), '.', ''), ',', '.')::decimal)*0.5))
						from
							consulta_cardapio_documento ccd
						where
							consulta_id = <%CONSULTA_ID%>
							and chave = 'Valor solicitado'
					) 
					when (select retorna_valor_risco(<%CONSULTA_ID%>, 373)) = 'Risco Baixo' 
					then (
						select
							concat('R$ ', ((replace(replace(replace(valor, 'R$', ''), '.', ''), ',', '.')::decimal)*0.3))
						from
							consulta_cardapio_documento ccd
						where
							consulta_id = <%CONSULTA_ID%>
							and chave = 'Valor solicitado'
					)
				end
		),
		'Calculando Valor'
	)
	
	
	

/*
********************************** CRIEI DOIS ITENS DE CARDÁPIO (472, 473)
********************************** CRIEI DOIS GRUPOS (25809, 25810)
 */

--CARDÁPIOS CRIADOS 
select * from cardapio c where c.id in (472, 473, 336 , 361) ----361 EXEMPLO
	
	
--GRUPO RELACIONADO AS TELAS DO PRODUTO 
select * from grupo_tela gt where tela_id in (1419, 1420) and grupo_id in (25809 , 25810)


--RELACIONO O CARDÁPIO COM O GRUPO 25809(PJ) 
select * from cardapio_grupo cg where grupo_id in (25809, 25810)







	