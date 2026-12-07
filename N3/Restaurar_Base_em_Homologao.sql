/***** BD do PDV (Executar antes de iniciar PDV) *****************/
update ConfiguracoesPosto set UtilizaBaixaAutomaticaAbastecimento = 0
UPDATE DocumentoFiscalAguardando SET QuantidadeTentativas = 10
UPDATE ConfiguracaoEstabelecimento SET ConfirmacaoAutomaticaContingencia = 0,ConfirmacaoAutomaticaContingenciaNFe = 0;
UPDATE Usuario SET Senha = 'SnQrcwig2s5u7piYVS3E6w==';
DELETE FROM DocumentoFiscalNaoEnviado
DELETE FROM TurnoNaoEnviado

--> Identifica empresa e PDV
SELECT id,CpfCnpj,RgIE,ApelidoFantasia FROM ParceiroNegocio WHERE id IN (SELECT Id FROM Estabelecimento WHERE CNPJ IN (SELECT TOP 1 REPLACE(REPLACE(REPLACE(CNPJ, '.', ''), '/', ''), '-', '') AS CNPJ FROM DadosBasicosDocumento));
SELECT id,NumeroCaixa FROM DadosBasicosDocumento
SELECT NFCeNeverStopAtivar,NFCeNeverStopTimeOut,ConfirmacaoAutomaticaContingencia,HabilitaModoContingenciaAutomaticoNFe,ConfirmacaoAutomaticaContingenciaNFe,NFCePermitirDataRetroativa,NFePermitirDataRetroativa FROM ConfiguracaoEstabelecimento WHERE id IN (SELECT Id FROM Estabelecimento WHERE CNPJ IN (SELECT TOP 1 REPLACE(REPLACE(REPLACE(CNPJ, '.', ''), '/', ''), '-', '') AS CNPJ FROM DadosBasicosDocumento));
SELECT HabilitaModoContingenciaAutomatico FROM ConfiguracaoNFCe WHERE id IN (SELECT Id FROM Estabelecimento WHERE CNPJ IN (SELECT TOP 1 REPLACE(REPLACE(REPLACE(CNPJ, '.', ''), '/', ''), '-', '') AS CNPJ FROM DadosBasicosDocumento));

--------------------------------------------------------------------------------------------------------------------------------------------------------------------
/***** BD do GerenciadorPDV (Executar antes de iniciar GerenciadorPDV) *****************/

---> Executar select que retorna o delete, e executar os delete.
SELECT 'DELETE FROM [' + SCHEMA_NAME(schema_id) + '].[' + name + '];' AS delete_statement
FROM sys.tables
WHERE name LIKE '%naoenvi%'

---> Consultar PDV cadastrados, apagar e criar novamente.
SELECT * 
	FROM InformacoesPDV

DELETE FROM ConfiguracaoTerminalPOSNavs	
DELETE FROM ItemConfiguracaoSeriePayPDV
DELETE FROM ItemConfiguracaoSerieLIOPDV
DELETE FROM ConfiguracaoTerminalPOSMetaPay
DELETE FROM ConfiguracaoTerminalPOSCieloLio
DELETE FROM InformacoesPDV

UPDATE UsuarioCarga SET Senha = 'SnQrcwig2s5u7piYVS3E6w==';
	
INSERT INTO InformacoesPDV (ECF,IpAddress,Porta,CNPJ,IE,ProtocoloHttp)  
SELECT TOP 1 caixa.NumeroCaixa,HOST_NAME(),'50000',estabelecimento.CNPJ,estabelecimento.InscricaoEstadual,0 
FROM EstabelecimentoCarga estabelecimento,CaixaCarga caixa
WHERE estabelecimento.CNPJ = '@CNPJEmpresa'
AND caixa.NumeroCaixa = '@NumeroCaixa'

--------------------------------------------------------------------------------------------------------------------------------------------------------------------
/***** BD do Global (Executar antes de iniciar Global) *******/
---> Executar select que retorna o delete, e executar os delete. *******/
SELECT 'DELETE FROM [' + SCHEMA_NAME(schema_id) + '].[' + name + '];' AS delete_statement
FROM sys.tables
WHERE name LIKE '%naoenvi%'

---> APAGAR CARGA NO SCRIPT ANTERIOR e DEPOIS APLICAR SCRIPTS ABAIXO.
DELETE FROM CAD_ParceiroNegocioNaoEnviado
DELETE FROM Cad_GerenciadorPdv;
DELETE FROM [Fiscal.DFe.NFe].XmlConfiguracaoDFeNaoEnviado;
DELETE FROM [Estoque.OffLine].EstoqueConsolidadoMercadoria;
DELETE FROM CAD_AlteracaoRapidaDadosMercadoriaItens
DELETE FROM CAD_AlteracaoRapidaDadosMercadoria

DELETE FROM [CFG_Integracao99Taxi];
DELETE FROM [CFG_IntegracaoBI];
DELETE FROM [CFG_IntegracaoBigdim];
DELETE FROM [CFG_IntegracaoBRLogi];
DELETE FROM [CFG_IntegracaoContabil];
DELETE FROM [CFG_IntegracaoDominio];
DELETE FROM [CFG_IntegracaoFiscal];
DELETE FROM [CFG_IntegracaoImends];
DELETE FROM [CFG_IntegracaoIpiranga];
DELETE FROM [CFG_IntegracaoMixFiscal];
DELETE FROM [CFG_IntegracaoPixDireto];
DELETE FROM [CFG_IntegracaoRedeFrotas];
DELETE FROM [CFG_IntegracaoRP];
DELETE FROM [CFG_IntegracaoSAP];
DELETE FROM [CFG_IntegracaoSDR];
DELETE FROM [CFG_IntegracaoTicketLog];
DELETE FROM [CFG_IntegracaoTicketLogNaoEnviado];
DELETE FROM [FinanceiroUtil].[ControleTransacaoConciliacaoIntegracao];
DELETE FROM [Financeiro.ConciliacaoIntegracao].[VendasPagasIntegracao];
DELETE FROM [Financeiro.ConciliacaoIntegracao].[VendasPagasTitulosIntegracao];
DELETE FROM cfg_email;

UPDATE CFG_ConfiguracoesBomba SET ip='127.0.0.1',Maquina = HOST_NAME(),Ativo = 0,PortaAutomacao = NULL,IdMetaPista =NULL /* INFORMAR O IP DA SUA MÁQUINA */,Porta = 50000,IpDnsPorta = 'MANUAL', TipoComunicacao = 16 /*BOMBA MANUAL*/ ,TipoComunicacaoMetaPista = 0,placa = 3,TempoEnvioData = 0;
UPDATE PST_Bico set Encerrante = NULL,TipoAutomacaoAnterior = 3
UPDATE ACS_Usuario SET Senha = 'SnQrcwig2s5u7piYVS3E6w==';
UPDATE ACS_Empresa SET IdPerfil = 3 
INSERT INTO ACS_Usuario_Has_PerfisAcesso VALUES (1,2)
IF NOT EXISTS (SELECT 1 FROM ACS_Usuario_Has_PerfisAcesso usPerfil WHERE EXISTS (SELECT * FROM ACS_Perfil per WHERE per.Id = usPerfil.IdPerfilAcesso and per.Descricao = 'USUARIO') AND EXISTS (SELECT * FROM ACS_Usuario us WHERE us.Id = usPerfil.IdUsuario and us.Login = 'USUÁRIO META'))
BEGIN 
INSERT INTO ACS_Usuario_Has_PerfisAcesso (IdUsuario,IdPerfilAcesso)
SELECT u.id,p.Id FROM ACS_Usuario u, ACS_Perfil p WHERE u.Login = 'USUÁRIO META' AND p.Descricao = 'USUARIO'
END
UPDATE CAD_parceironegocio SET email = NULL
UPDATE CFG_Email set Email='ambiente@teste.com';
UPDATE CFG_NotaFiscalEletronica SET EmissaoAmbiente = 2
UPDATE NFE_TransacaoEmissao SET TipoAmbiente = 2
UPDATE NFE_DocumentoFiscalAguardando SET QuantidadeTentativas = 10
UPDATE CFG_ServicosGlobal SET Habilitado=0
UPDATE CFG_ItemServicosGlobal SET Habilitado=0
UPDATE CFG_ItemServicosGlobal SET Habilitado=0 WHERE descricao like '%email%';
UPDATE CFG_ItemServicosGlobal SET Habilitado = 0 WHERE Descricao like '%manif%';
UPDATE CFG_ItemServicosGlobal SET Habilitado = 0 WHERE Descricao like '%nfe%';
UPDATE [CargaMovimentacao].PDV_TurnoTemp SET ProcessadoEm = GETDATE(),DescricaoErro = NULL
UPDATE [CargaMovimentacao].PDV_DocumentoFiscalTemp SET ProcessadoEm = GETDATE(),DescricaoErro = NULL

UPDATE ACS_Empresa SET IdContabilista = NUll
DELETE FROM CAD_ContabilistaEmpresa

UPDATE CFG_ServicosGlobal SET Habilitado = 1 WHERE Descricao LIKE '%NotificacaoCargaPendenteParaMetaPista%'
UPDATE CFG_ServicosGlobal SET Habilitado = 1 WHERE Descricao LIKE '%NotificacaoCargaPendenteParaGerenciadorPDV%'
UPDATE CFG_ServicosGlobal SET Habilitado = 1 WHERE Descricao LIKE '%ControleStatusGerenciador%'
UPDATE CFG_ServicosGlobal SET Habilitado = 1 WHERE Descricao LIKE '%NotificacaoCargaPrioritariaParaGerenciadorPDV%'

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--> Trocar ambiente de Produção para Homologação

--> Ambiente: 1 --> Produção | 2 --> Homologação;

--Atualizar ambiente de emissao de notas(NFe/NFCe) para HOMOLOGACAO e atualizar notas já emitidas para HOMOLOGACAO
IF(EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS c WHERE c.TABLE_NAME = 'CFG_NotaFiscalEletronica' AND c.COLUMN_NAME = 'EmissaoAmbiente'))
BEGIN 
IF EXISTS (SELECT 1 FROM CFG_NotaFiscalEletronica WHERE EmissaoAmbiente = 1)
BEGIN
UPDATE CFG_NotaFiscalEletronica SET EmissaoAmbiente = 2
END
END
 
IF(EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS c WHERE c.TABLE_NAME = 'NFE_TransacaoEmissao' AND c.COLUMN_NAME = 'TipoAmbiente'))
BEGIN 
IF EXISTS (SELECT 1 FROM NFE_TransacaoEmissao WHERE TipoAmbiente = 1)
BEGIN
UPDATE NFE_TransacaoEmissao SET TipoAmbiente = 2
END
END
 
--Atualizar ambiente de emissao de CT-e para HOMOLOGACAO e atualizar CTe já emitidas para HOMOLOGACAO

IF(EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS c WHERE c.TABLE_NAME = 'CFG_ConhecimentoTransporteEletronico' AND c.COLUMN_NAME = 'EmissaoAmbiente'))
BEGIN 
IF EXISTS (SELECT 1 FROM CFG_ConhecimentoTransporteEletronico WHERE EmissaoAmbiente = 1)
BEGIN
UPDATE CFG_ConhecimentoTransporteEletronico SET EmissaoAmbiente = 2
END
END
 
IF(EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS c WHERE c.TABLE_NAME = 'CTE_TransacaoEmissao' AND c.COLUMN_NAME = 'TipoAmbiente'))
BEGIN 
IF EXISTS (SELECT 1 FROM CTE_TransacaoEmissao WHERE TipoAmbiente = 1)
BEGIN
UPDATE CTE_TransacaoEmissao SET TipoAmbiente = 2
END
END
 
--Atualizar ambiente de emissao de NFS-e para HOMOLOGACAO e atualizar NFSe já emitidas para HOMOLOGACAO
 
IF(EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS c WHERE c.TABLE_NAME = 'CFG_NotaFiscalServicoEletronica' AND c.COLUMN_NAME = 'EmissaoAmbiente'))
BEGIN 
IF EXISTS (SELECT 1 FROM CFG_NotaFiscalServicoEletronica WHERE EmissaoAmbiente = 1)
BEGIN
UPDATE CFG_NotaFiscalServicoEletronica SET EmissaoAmbiente = 2
END
END
 
IF(EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS c WHERE c.TABLE_NAME = 'SVC_TransacaoEmissao' AND c.COLUMN_NAME = 'TipoAmbiente'))
BEGIN 
IF EXISTS (SELECT 1 FROM SVC_TransacaoEmissao WHERE TipoAmbiente = 1)
BEGIN
UPDATE SVC_TransacaoEmissao SET TipoAmbiente = 2
END
END

--Atualizar ambiente de emissao de MDF-e para HOMOLOGACAO
IF(EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS c WHERE c.TABLE_NAME = 'MDF_TransacaoEmissao' AND c.COLUMN_NAME = 'TipoAmbiente'))
BEGIN 
IF EXISTS (SELECT 1 FROM MDF_TransacaoEmissao WHERE TipoAmbiente = 1)
BEGIN
UPDATE MDF_TransacaoEmissao SET TipoAmbiente = 2
END
END
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
