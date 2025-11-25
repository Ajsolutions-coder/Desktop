unit UDMOrdemProducao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, RDprint,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet, ACBrBase,
  ACBrETQ;

type
  TDMOrdemProducao = class(TDataModule)
    fdtrnsOrdemProducao: TFDTransaction;
    dsLISTA_ORDEM_PRODUCAO: TDataSource;
    fdqryLISTA_ORDEM_PRODUCAO_ITEM: TFDQuery;
    dsLISTA_ORDEM_PRODUCAO_ITEM: TDataSource;
    rdprtOrdemProducao: TRDprint;
    fdqryTB_ORDEM_PRODUCAO: TFDQuery;
    dsTB_ORDEM_PRODUCAO: TDataSource;
    fdqryTB_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_ID: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField;
    fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField;
    fdqryTB_ORDEM_PRODUCAOOP_STATUS: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_ORIGEM: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_USUARIO: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField;
    fdqryLISTA_ORDEM_PRODUCAO: TFDQuery;
    fdqryLISTA_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_ID: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField;
    fdqryLISTA_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField;
    fdqryLISTA_ORDEM_PRODUCAOOP_STATUS: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOOP_ORIGEM: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_USUARIO: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField;
    fdqryLISTA_ORDEM_PRODUCAOCOL_NOME: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOPRD_DESCRICAO: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_TIPO_PRODUTO: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_UNIDADE: TStringField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMCOL_NOME: TStringField;
    fdqryTB_ORDEM_PRODUCAO_ITEM: TFDQuery;
    dsTB_ORDEM_PRODUCAO_ITEM: TDataSource;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOUSU_NOME: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_OBSERVACAO: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO: TFDQuery;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM: TFDQuery;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_STATUS: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ORIGEM: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_USUARIO: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOCOL_NOME: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOUSU_NOME: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMCOL_NOME: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_UNIDADE: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOTIPO_PRODUTO: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_NR_CONTROLE: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOOP_NR_CONTROLE: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOOP_DESCRICAO: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOPRD_DESCRICAO: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_SEQ_ORIGEM: TIntegerField;
    fdqryRel_Prod_Ordem_Producao: TFDQuery;
    fdqryRel_Prod_Ordem_Prod_Sintetico: TFDQuery;
    fdqryRel_Prod_Ordem_Prod_Analitico: TFDQuery;
    fdqryRel_Prod_Ordem_ProducaoPRD_DESCRICAO: TStringField;
    fdqryRel_Prod_Ordem_ProducaoOPI_VALOR_UNITARIO: TBCDField;
    fdqryRel_Prod_Ordem_ProducaoOPI_PRODUTO: TIntegerField;
    fdqryRel_Prod_Ordem_ProducaoOPI_TOTAL_CUSTO: TBCDField;
    frxdbdtstRel_Prod_Ordem_Prod_Sintetico: TfrxDBDataset;
    frxdbdtstRel_Prod_Ordem_Prod_Analitico: TfrxDBDataset;
    frxdbdtstRel_Prod_Ordem_Producao: TfrxDBDataset;
    frxRel_Prod_Ordem_Prod_Analitico: TfrxReport;
    fdqryRel_Prod_Ordem_Prod_SinteticoOP_PRODUTO: TIntegerField;
    fdqryRel_Prod_Ordem_Prod_SinteticoPRD_DESCRICAO: TStringField;
    fdqryRel_Prod_Ordem_Prod_SinteticoPRD_PRECO_CUSTO: TBCDField;
    fdqryRel_Prod_Ordem_Prod_SinteticoOP_QUANTIDADE: TBCDField;
    fdqryRel_Prod_Ordem_Prod_SinteticoOPI_TOTAL_CUSTO: TBCDField;
    frxRel_Prod_Ordem_Prod_Sintetico: TfrxReport;
    frxRel_Prod_Ordem_Producao: TfrxReport;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOP_PRODUTO: TIntegerField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoPRD_DESCRICAO_ORDEM: TStringField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOP_QUANTIDADE: TBCDField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_PRODUTO: TIntegerField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoPRD_DESCRICAO: TStringField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_VALOR_UNITARIO: TBCDField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_TOTAL_CUSTO: TBCDField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoPRD_PRECO_CUSTO: TBCDField;
    fdqryRel_Prod_Ordem_ProducaoPRD_PRECO_CUSTO: TBCDField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_PROD_CUSTO: TBCDField;
    fdqryRel_Prod_Ordem_ProducaoOPI_PROD_CUSTO: TBCDField;
    fdqryLISTA_MOVIMENTO_CONTA: TFDQuery;
    fdqryLISTA_MOVIMENTO_CONTAMOV_EMPRESA: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_ID: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_EMISSAO: TDateField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_VALOR: TBCDField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_COMPENSADO: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_COMPENSADO: TDateField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_AGENDADO: TDateField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_USUARIO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_HISTORICO: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_OBSERVACAO: TBlobField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_STATUS: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAUSU_NOME: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_ORIGEM: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_ID_ORIGEM: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_DEBITO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_CREDITO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_DB: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_DB: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_CR: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_CR: TStringField;
    dsLISTA_MOVIMENTO_CONTA: TDataSource;
    fdqryTB_ORDEM_PRODUCAOOP_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ORDEM_PRODUCAOOP_VALOR_TOTAL: TBCDField;
    fdqryTB_ORDEM_PRODUCAOFC_VALOR_TOTAL: TCurrencyField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_QUANTIDADE: TBCDField;
    fdqryRel_Prod_Ordem_ProducaoOPI_QUANTIDADE: TBCDField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_FORNECEDOR: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_LOTE: TStringField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_FORNECEDOR: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_LOTE: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_FORNECEDOR: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_LOTE: TStringField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_CODIGO_BARRAS: TStringField;
    dsLISTA_ENVASAMENTO: TDataSource;
    fdqryLISTA_ENVASAMENTO: TFDQuery;
    fdqryTB_ENVASAMENTO: TFDQuery;
    dsTB_ENVASAMENTO: TDataSource;
    fdqryTB_ENVASAMENTOOPE_EMPRESA: TIntegerField;
    fdqryTB_ENVASAMENTOOPE_ORDEM_PRODUCAO: TIntegerField;
    fdqryTB_ENVASAMENTOOPE_SEQUENCIA: TIntegerField;
    fdqryTB_ENVASAMENTOOPE_QUANTIDADE: TBCDField;
    fdqryTB_ENVASAMENTOOPE_DT_EMISSAO: TDateField;
    fdqryTB_ENVASAMENTOOPE_COLABORADOR: TIntegerField;
    fdqryTB_ENVASAMENTOOPE_VALOR_UNITARIO: TBCDField;
    fdqryTB_ENVASAMENTOOPE_VALOR_TOTAL: TBCDField;
    fdqryTB_ENVASAMENTOOPE_PRODUTO: TIntegerField;
    fdqryTB_ENVASAMENTOOPE_UNIDADE: TStringField;
    fdqryTB_ENVASAMENTOOPE_TIPO_PRODUTO: TStringField;
    fdqryTB_ENVASAMENTOOPE_FORNECEDOR: TIntegerField;
    fdqryTB_ENVASAMENTOOPE_LOTE: TStringField;
    fdqryTB_ENVASAMENTOOPE_CODIGO_BARRAS: TStringField;
    fdqryLISTA_ENVASAMENTOOPE_EMPRESA: TIntegerField;
    fdqryLISTA_ENVASAMENTOOPE_ORDEM_PRODUCAO: TIntegerField;
    fdqryLISTA_ENVASAMENTOOPE_SEQUENCIA: TIntegerField;
    fdqryLISTA_ENVASAMENTOOPE_QUANTIDADE: TBCDField;
    fdqryLISTA_ENVASAMENTOOPE_DT_EMISSAO: TDateField;
    fdqryLISTA_ENVASAMENTOOPE_COLABORADOR: TIntegerField;
    fdqryLISTA_ENVASAMENTOOPE_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_ENVASAMENTOOPE_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ENVASAMENTOOPE_PRODUTO: TIntegerField;
    fdqryLISTA_ENVASAMENTOOPE_UNIDADE: TStringField;
    fdqryLISTA_ENVASAMENTOOPE_TIPO_PRODUTO: TStringField;
    fdqryLISTA_ENVASAMENTOOPE_FORNECEDOR: TIntegerField;
    fdqryLISTA_ENVASAMENTOOPE_LOTE: TStringField;
    fdqryLISTA_ENVASAMENTOOPE_CODIGO_BARRAS: TStringField;
    fdqryLISTA_ENVASAMENTOPRD_DESCRICAO: TStringField;
    fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO: TIntegerField;
    fdqryLISTA_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO: TIntegerField;
    ACBrETQ: TACBrETQ;
    dsETIQUETA_ENVASAMENTO: TDataSource;
    fdqryETIQUETA_ENVASAMENTO: TFDQuery;
    fdqryETIQUETA_ENVASAMENTOOPE_EMPRESA: TIntegerField;
    fdqryETIQUETA_ENVASAMENTOOPE_ORDEM_PRODUCAO: TIntegerField;
    fdqryETIQUETA_ENVASAMENTOOPE_SEQUENCIA: TIntegerField;
    fdqryETIQUETA_ENVASAMENTOOPE_QUANTIDADE: TBCDField;
    fdqryETIQUETA_ENVASAMENTOOPE_DT_EMISSAO: TDateField;
    fdqryETIQUETA_ENVASAMENTOOPE_COLABORADOR: TIntegerField;
    fdqryETIQUETA_ENVASAMENTOOPE_VALOR_UNITARIO: TBCDField;
    fdqryETIQUETA_ENVASAMENTOOPE_VALOR_TOTAL: TBCDField;
    fdqryETIQUETA_ENVASAMENTOOPE_PRODUTO: TIntegerField;
    fdqryETIQUETA_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO: TIntegerField;
    fdqryETIQUETA_ENVASAMENTOOPE_UNIDADE: TStringField;
    fdqryETIQUETA_ENVASAMENTOOPE_TIPO_PRODUTO: TStringField;
    fdqryETIQUETA_ENVASAMENTOOPE_FORNECEDOR: TIntegerField;
    fdqryETIQUETA_ENVASAMENTOOPE_LOTE: TStringField;
    fdqryETIQUETA_ENVASAMENTOOPE_CODIGO_BARRAS: TStringField;
    fdqryETIQUETA_ENVASAMENTOPRD_DESCRICAO: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOOP_SEQ_LOTE: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_SEQ_LOTE: TIntegerField;
    fdqryLISTA_ENVASAMENTOQTD_FALTA: TCurrencyField;
    fdqryTB_ORDEM_PRODUCAOOP_QTD_TOTAL_ENVASADO: TBCDField;
    fdqryTB_ORDEM_PRODUCAOFC_QTD_ENVASADA: TFloatField;
    fdqryTB_ORDEM_PRODUCAOOP_RESTANTE_A_ENVASAR: TBCDField;
    fdqryETIQUETA_ENVASAMENTOPRDE_QUANTIDADE: TBCDField;
    dsENVASAMENTO_OP_AUTOMATICA: TDataSource;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA: TFDQuery;
    fdqryLISTA_OP_AUTOMATICA: TFDQuery;
    dsLISTA_OP_AUTOMATICA: TDataSource;
    fdqryLISTA_OP_AUTOMATICAOP_EMPRESA: TIntegerField;
    fdqryLISTA_OP_AUTOMATICAOP_ID: TIntegerField;
    fdqryLISTA_OP_AUTOMATICAOP_NR_CONTROLE: TStringField;
    fdqryLISTA_OP_AUTOMATICAOP_PRODUTO: TIntegerField;
    fdqryLISTA_OP_AUTOMATICAOP_DESCRICAO: TStringField;
    fdqryLISTA_OP_AUTOMATICAOP_DT_EMISSAO: TDateField;
    fdqryLISTA_OP_AUTOMATICAOP_QUANTIDADE: TBCDField;
    fdqryLISTA_OP_AUTOMATICAOP_VALOR_TOTAL: TBCDField;
    fdqryLISTA_OP_AUTOMATICAOP_STATUS: TStringField;
    fdqryLISTA_OP_AUTOMATICAOP_ORIGEM: TStringField;
    fdqryLISTA_OP_AUTOMATICAOP_ID_ORIGEM: TIntegerField;
    fdqryLISTA_OP_AUTOMATICAOP_USUARIO: TIntegerField;
    fdqryLISTA_OP_AUTOMATICAOP_COLABORADOR: TIntegerField;
    fdqryLISTA_OP_AUTOMATICAOP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_OP_AUTOMATICAOP_DT_PRODUCAO: TDateField;
    fdqryLISTA_OP_AUTOMATICAOP_TIPO_PRODUTO: TStringField;
    fdqryLISTA_OP_AUTOMATICAOP_UNIDADE: TStringField;
    fdqryLISTA_OP_AUTOMATICAOP_SEQ_ORIGEM: TIntegerField;
    fdqryLISTA_OP_AUTOMATICAOP_SEQ_LOTE: TIntegerField;
    fdqryLISTA_OP_AUTOMATICAOP_QTD_TOTAL_ENVASADO: TBCDField;
    fdqryLISTA_OP_AUTOMATICAOP_RESTANTE_A_ENVASAR: TBCDField;
    fdqryLISTA_OP_AUTOMATICAOP_OBSERVACAO: TStringField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_EMPRESA: TIntegerField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_ORDEM_PRODUCAO: TIntegerField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_PRODUTO_ENVASAMENTO: TIntegerField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_SEQUENCIA: TIntegerField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_QUANTIDADE: TBCDField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_DT_EMISSAO: TDateField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_COLABORADOR: TIntegerField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_PRODUTO: TIntegerField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_UNIDADE: TStringField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_TIPO_PRODUTO: TStringField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_FORNECEDOR: TIntegerField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_LOTE: TStringField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_CODIGO_BARRAS: TStringField;
    fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAPRDE_QUANTIDADE: TBCDField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEM: TFDQuery;
    dsLISTA_ORDEM_PROD_ENVASA_ITEM: TDataSource;
    fdqryTB_ORDEM_PROD_ENVASA_ITEM: TFDQuery;
    dsTB_ORDEM_PROD_ENVASA_ITEM: TDataSource;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_EMPRESA: TIntegerField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_ORDEM_PRODUCAO: TIntegerField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_SEQUENCIA: TIntegerField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_QUANTIDADE: TBCDField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_DT_EMISSAO: TDateField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_COLABORADOR: TIntegerField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO: TIntegerField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_FORNECEDOR: TIntegerField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_LOTE: TStringField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_UNIDADE: TStringField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_TIPO_PRODUTO: TStringField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMCOL_NOME: TStringField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_EMPRESA: TIntegerField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_ORDEM_PRODUCAO: TIntegerField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_SEQUENCIA: TIntegerField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_QUANTIDADE: TBCDField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_DT_EMISSAO: TDateField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_COLABORADOR: TIntegerField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_UNITARIO: TBCDField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_TOTAL: TBCDField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO: TIntegerField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_FORNECEDOR: TIntegerField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_LOTE: TStringField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_UNIDADE: TStringField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_CODIGO_BARRAS: TStringField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_TIPO_PRODUTO: TStringField;
    fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO_ENVASA: TIntegerField;
    fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO_ENVASA: TIntegerField;
    procedure rdprtOrdemProducaoNewPage(Sender: TObject; Pagina: Integer);
    procedure fdqryTB_ORDEM_PRODUCAOCalcFields(DataSet: TDataSet);
    procedure fdqryTB_ENVASAMENTOCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      Linha: Integer;
  end;

var
  DMOrdemProducao: TDMOrdemProducao;
  Linha: Integer;
implementation


uses UDMBase, UClassGlobal, UClassOrdemProducao;

{$R *.dfm}

procedure TDMOrdemProducao.fdqryTB_ENVASAMENTOCalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
begin
  with DMOrdemProducao do
  begin
    fdqryTB_ORDEM_PRODUCAOFC_QTD_ENVASADA.AsFloat := 0;
    // Custo
    registro := fdqryLISTA_ENVASAMENTO.GetBookmark;
    fdqryLISTA_ENVASAMENTO.DisableControls;
    try
      fdqryLISTA_ENVASAMENTO.First;
      while not(fdqryLISTA_ENVASAMENTO.Eof) do
      begin
        //fdqryTB_ORDEM_PRODUCAOFC_QTD_ENVASADA.AsCurrency := fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency - fdqryLISTA_ENVASAMENTOOPE_QUANTIDADE.AsCurrency;
        fdqryTB_ORDEM_PRODUCAOFC_QTD_ENVASADA.AsCurrency := fdqryTB_ORDEM_PRODUCAOFC_QTD_ENVASADA.AsCurrency + fdqryLISTA_ENVASAMENTOOPE_QUANTIDADE.AsCurrency;

        fdqryLISTA_ENVASAMENTO.Next;
      end;
    finally
      if (Registro <> nil) and (fdqryLISTA_ENVASAMENTO.RecordCount > 0) then
      begin
        fdqryLISTA_ENVASAMENTO.GotoBookmark(Registro);
        fdqryLISTA_ENVASAMENTO.FreeBookmark(Registro);
      end;
      fdqryLISTA_ENVASAMENTO.EnableControls;

    end;
  end;

end;

procedure TDMOrdemProducao.fdqryTB_ORDEM_PRODUCAOCalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
begin

  fdqryTB_ORDEM_PRODUCAOFC_VALOR_TOTAL.AsCurrency := 0;
  // Custo
  registro := fdqryLISTA_ORDEM_PRODUCAO_ITEM.GetBookmark;
  fdqryLISTA_ORDEM_PRODUCAO_ITEM.DisableControls;
  try
    fdqryLISTA_ORDEM_PRODUCAO_ITEM.First;
    while not(fdqryLISTA_ORDEM_PRODUCAO_ITEM.Eof) do
    begin
      fdqryTB_ORDEM_PRODUCAOFC_VALOR_TOTAL.AsCurrency := fdqryTB_ORDEM_PRODUCAOFC_VALOR_TOTAL.AsCurrency
                                                         + fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL.AsCurrency;

      fdqryLISTA_ORDEM_PRODUCAO_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_ORDEM_PRODUCAO_ITEM.RecordCount > 0) then
    begin
      fdqryLISTA_ORDEM_PRODUCAO_ITEM.GotoBookmark(Registro);
      fdqryLISTA_ORDEM_PRODUCAO_ITEM.FreeBookmark(Registro);
    end;
    fdqryLISTA_ORDEM_PRODUCAO_ITEM.EnableControls;

  end;

end;

procedure TDMOrdemProducao.rdprtOrdemProducaoNewPage(Sender: TObject;
  Pagina: Integer);
begin
{
123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
         10        20        30        40        50        60        70        80         90
|---------------------------------------------------------------------------------------------|
|                                 RAZAO SOCIAL DA EMPRESA                                     |
|ORDEM PRODUCAO                                                              99/99/9999 99:99 |
|---------------------------------------------------------------------------------------------|
|ORD.PROD  PROD/SERV DESCRICAO                      UN    TIPO        QTD     RESPONSAVEL     |
|---------------------------------------------------------------------------------------------|
|00000001    8071389 ACHOCOLATADO DANETE            UN  PROD.ACABADO 0000003  NOME RESPONSAVE |
|---------------------------------------------------------------------------------------------|
|       CODIGO  SERV/MAT.PRIMA                                        UN     QTDE             |
|       -----------------------------------------------------------------------------         |
|       000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                           CX  00.000,000          |
|       000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                           CX  00.000,000          |
|OBSERVAÇAO: OBSERVACAO                                                                       |
|                                                                                             |
|                                                                                             |
|---------------------------------------------------------------------------------------------|

                            _________________________________________
                                    ASSINATURA RESPONSAVEL                      }

  rdprtOrdemProducao.Impf(2, Round(48 - (Length(TGlobal.GetInstance.EmpFantasia)/2)), TGlobal.GetInstance.EmpFantasia, [normal, negrito]);
  rdprtOrdemProducao.Impf(3, 2, 'ORDEM DE PRODUCAO', [negrito]);
  rdprtOrdemProducao.Imp(3, 78, FormatDateTime('DD/MM/YYYY HH:MM', getNow));
  rdprtOrdemProducao.LinhaH(4, 01, 96, 0, false); //Imprime linha separando
  rdprtOrdemProducao.Impf(5, 2, 'ORD.PROD  PROD/SERV DESCRICAO                       UN    TIPO      QUANTID. RESPONSAVEL', [negrito]);
  rdprtOrdemProducao.LinhaH(6, 01, 96, 0, false); //Imprime linha separando
  Linha := 7;
end;

end.
