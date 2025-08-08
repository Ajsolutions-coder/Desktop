unit UDmControleVersao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.UI.Intf, FireDAC.Stan.Async, Forms,
  FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util, FireDAC.Stan.Intf, Dialogs,
  FireDAC.Comp.Script, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.DApt, Data.DB, FireDAC.Comp.Client, FireDAC.Comp.DataSet,
  System.Actions, Vcl.ActnList, FireDAC.VCLUI.Script, FireDAC.Comp.UI,
  FireDAC.ConsoleUI.Script;

type
  TDMControleVersao = class(TDataModule)
    fdqryLISTA_CONTROLE_VERSAO: TFDQuery;
    fdtrnsControleVersao: TFDTransaction;
    fdqryLISTA_CONTROLE_VERSAOCTR_VERSAO: TStringField;
    fdqryLISTA_CONTROLE_VERSAOCTR_STATUS: TStringField;
    fdqryLISTA_CONTROLE_VERSAOCTR_SCRIPT: TBlobField;
    fdqryLISTA_CONTROLE_VERSAOCTR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CONTROLE_VERSAOCTR_DT_ATUALIZACAO: TSQLTimeStampField;
    dsLISTA_CONTROLE_VERSAO: TDataSource;
    fdscrptATUALIZAR: TFDScript;
    fdqryLISTA_CONTROLE_VERSAOCTR_ACAO: TStringField;
    fdqryLISTA_CONTROLE_VERSAOCTR_LOG: TBlobField;
    fdqryLISTA_CONTROLE_VERSAOCTR_ERROS: TBlobField;
    fdqryLISTA_CONTROLE_VERSAOCTR_ID: TIntegerField;
    actlstScripts: TActionList;
    FDGUIxScriptDialog1: TFDGUIxScriptDialog;
    dsConexoes: TDataSource;
    Conexoes: TFDQuery;
    qryExcluirSql: TFDQuery;
    fdqryLISTA_CONTROLE_VERSAOCTR_ID1: TIntegerField;
    fdqry: TStringField;
    fdqry1: TStringField;
    fdqry2: TBlobField;
    fdqry3: TSQLTimeStampField;
    fdqry4: TSQLTimeStampField;
    fdqry5: TStringField;
    fdqry6: TBlobField;
    fdqry7: TBlobField;
    fdqryConexoesMONATTACHMENT_ID: TIntegerField;
    fdqryConexoesMONSERVER_PID: TIntegerField;
    ConexoesMONSTATE: TSmallintField;
    fdqryConexoesMONATTACHMENT_NAME: TStringField;
    fdqryConexoesMONUSER: TStringField;
    fdqryConexoesMONROLE: TStringField;
    fdqryConexoesMONREMOTE_PROTOCOL: TStringField;
    fdqryConexoesMONREMOTE_ADDRESS: TStringField;
    fdqryConexoesMONREMOTE_PID: TIntegerField;
    ConexoesMONCHARACTER_SET_ID: TSmallintField;
    fdqryConexoesMONTIMESTAMP: TSQLTimeStampField;
    ConexoesMONGARBAGE_COLLECTION: TSmallintField;
    fdqryConexoesMONREMOTE_PROCESS: TStringField;
    fdqryConexoesMONSTAT_ID: TIntegerField;
    actVersao1: TAction;
    actVersao2: TAction;
    procedure fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
      const AMessage: string; AKind: TFDScriptOutputKind);
    procedure FDGUIxScriptDialog1Hide(Sender: TObject);
    procedure actVersao2Execute(Sender: TObject);
    procedure actVersao1Execute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vLog, vErro: TStringList;
  end;

var
  DMControleVersao: TDMControleVersao;


implementation

uses UDMBase, UControleVersao, UClassControleVersao;

{$R *.dfm}

//procedure TDMControleVersao.actScript138bExecute(Sender: TObject);
//var
//  vSql: TStringList;
//  vArqScript: string;
//begin
//  vSql := TStringList.Create;
//  try
//    vSql.Clear;
//    vSql.Add(' /******************************************************************************/     ');
//    vSql.Add(' /****                           Altering tables                            ****/     ');
//    vSql.Add(' /******************************************************************************/     ');
//    vSql.Add(' ALTER TABLE TB_PROD_GRUPO                                                            ');
//    vSql.Add('   ADD PGRU_EXPORTAR_PEDIDO VARCHAR(1) /* COLLATE NONE - default */;                  ');
//    vSql.Add(' DESCRIBE FIELD PGRU_EXPORTAR_PEDIDO TABLE TB_PROD_GRUPO                              ');
//    vSql.Add(' ''SE MARCADO NÃO EXPORTA O GRUPO PARA EMPRESA DESEJADA NA RECEPÇAO'' ;               ');
//    vSql.Add(' /******************************************************************************/     ');
//    vSql.Add(' /****              Creating tables (without computed fields)               ****/     ');
//    vSql.Add(' /******************************************************************************/     ');
//    vSql.Add(' CREATE TABLE TB_RECEPCAO_PEDIDO_CONF (                                               ');
//    vSql.Add('     RPC_EMPRESA INTEGER,                                                             ');
//    vSql.Add('     RPC_OUTRA_EMPRESA VARCHAR(1) /* COLLATE NONE - default */,                       ');
//    vSql.Add('     RPC_EMPRESA_PADRAO INTEGER);                                                     ');
//    UClassControleVersao.InserirScript(actScript138b.Caption, '1.1.0.38b', vSql);
//  finally
//    FreeAndNil(vSql);
//  end;
//end;

procedure TDMControleVersao.actVersao1Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/                                                                                               ');
    vSql.Add('  CREATE TABLE TB_EMP_CONF_IMENDES (                                                                                                                                            ');
    vSql.Add('     EMPI_EMPRESA INTEGER NOT NULL,                                                                                                                                             ');
    vSql.Add('     EMPI_CNPJ VARCHAR(14) /* COLLATE NONE - default */,                                                                                                                        ');
    vSql.Add('     EMPI_LOGIN VARCHAR(30) /* COLLATE NONE - default */,                                                                                                                       ');
    vSql.Add('     EMPI_SENHA VARCHAR(30) /* COLLATE NONE - default */,                                                                                                                       ');
    vSql.Add('     EMPI_AMBIENTE INTEGER,                                                                                                                                                     ');
    vSql.Add('     EMPI_QTDE_REG INTEGER,                                                                                                                                                     ');
    vSql.Add('     EMPI_TOKEN VARCHAR(255) /* COLLATE NONE - default */,                                                                                                                      ');
    vSql.Add('     EMPI_ATIVAR VARCHAR(1) /* COLLATE NONE - default */,                                                                                                                       ');
    vSql.Add('     EMPI_ULT_CONSULTA DATE,                                                                                                                                                    ');
    vSql.Add('     EMPI_REGIME_ESPECIAL VARCHAR(30) /* COLLATE NONE - default */,                                                                                                             ');
    vSql.Add('     EMPI_TIPO_REGIME_NORMAL INTEGER);                                                                                                                                          ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' CREATE TABLE TB_REPRESENTADA (                                                                                                                                                 ');
    vSql.Add('     REP_EMPRESA INTEGER NOT NULL,                                                                                                                                              ');
    vSql.Add('     REP_ID INTEGER NOT NULL,                                                                                                                                                   ');
    vSql.Add('     REP_TIPO_PESSOA VARCHAR(1) /* COLLATE NONE - default */,                                                                                                                   ');
    vSql.Add('     REP_RSOCIAL_NOME VARCHAR(100) /* COLLATE NONE - default */,                                                                                                                ');
    vSql.Add('     REP_FANTASIA_APELIDO VARCHAR(100) /* COLLATE NONE - default */,                                                                                                            ');
    vSql.Add('     REP_CNPJ_CPF VARCHAR(14) /* COLLATE NONE - default */,                                                                                                                     ');
    vSql.Add('     REP_IE_RG VARCHAR(18) /* COLLATE NONE - default */,                                                                                                                        ');
    vSql.Add('     REP_ENDERECO VARCHAR(100) /* COLLATE NONE - default */,                                                                                                                    ');
    vSql.Add('     REP_COMPLEMENTO VARCHAR(20) /* COLLATE NONE - default */,                                                                                                                  ');
    vSql.Add('     REP_NUMERO VARCHAR(10) /* COLLATE NONE - default */,                                                                                                                       ');
    vSql.Add('     REP_BAIRRO VARCHAR(50) /* COLLATE NONE - default */,                                                                                                                       ');
    vSql.Add('     REP_CIDADE INTEGER,                                                                                                                                                        ');
    vSql.Add('     REP_CEP VARCHAR(10) /* COLLATE NONE - default */,                                                                                                                          ');
    vSql.Add('     REP_TELEFONE VARCHAR(20) /* COLLATE NONE - default */,                                                                                                                     ');
    vSql.Add('     REP_FAX VARCHAR(20) /* COLLATE NONE - default */,                                                                                                                          ');
    vSql.Add('     REP_CELULAR VARCHAR(20) /* COLLATE NONE - default */,                                                                                                                      ');
    vSql.Add('     REP_EMAIL VARCHAR(50) /* COLLATE NONE - default */,                                                                                                                        ');
    vSql.Add('     REP_CONTATO VARCHAR(50) /* COLLATE NONE - default */,                                                                                                                      ');
    vSql.Add('     REP_OBSERVACAO VARCHAR(2000) /* COLLATE NONE - default */,                                                                                                                 ');
    vSql.Add('     REP_DT_CADASTRO DATE,                                                                                                                                                      ');
    vSql.Add('     REP_DT_INSTITUICAO DATE,                                                                                                                                                   ');
    vSql.Add('     REP_STATUS VARCHAR(1) /* COLLATE NONE - default */,                                                                                                                        ');
    vSql.Add('     REP_COMISSAO_FATURAMENTO NUMERIC(15,2),                                                                                                                                    ');
    vSql.Add('     REP_COMISSAO_RECEBIMENTO NUMERIC(15,2),                                                                                                                                    ');
    vSql.Add('     REP_COMISSAO_IPI NUMERIC(15,2),                                                                                                                                            ');
    vSql.Add('     REP_COMERCIALIZACAO BLOB,                                                                                                                                                  ');
    vSql.Add('     REP_PRAZO_ENTREGA INTEGER,                                                                                                                                                 ');
    vSql.Add('     REP_BANCO VARCHAR(10) /* COLLATE NONE - default */,                                                                                                                        ');
    vSql.Add('     REP_AGENCIA VARCHAR(10) /* COLLATE NONE - default */,                                                                                                                      ');
    vSql.Add('     REP_NUMERO_CONTA VARCHAR(10) /* COLLATE NONE - default */,                                                                                                                 ');
    vSql.Add('     REP_TITULAR_CONTA VARCHAR(255) /* COLLATE NONE - default */,                                                                                                               ');
    vSql.Add('     REP_INSC_MUNICIPAL VARCHAR(18) /* COLLATE NONE - default */,                                                                                                               ');
    vSql.Add('     REP_TELEFONE2 VARCHAR(20) /* COLLATE NONE - default */);                                                                                                                   ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_EMPRESA                                                                                                                                                         ');
    vSql.Add('  ADD EMP_CNAE VARCHAR(10) /* COLLATE NONE - default */;                                                                                                                        ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO                                                                                                                                                         ');
    vSql.Add('  ADD PRD_DT_CONSULTA_IMENDES DATE;                                                                                                                                             ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO                                                                                                                                                         ');
    vSql.Add('  ADD PRD_STATUS_CONSULTA_IMENDES VARCHAR(2000) /* COLLATE NONE - default */;                                                                                                   ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO                                                                                                                                                         ');
    vSql.Add('  ADD PRD_HR_CONSULTA_IMENDES TIME;                                                                                                                                             ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO                                                                                                                                                         ');
    vSql.Add('  ADD PRD_CONTROLE_IMENDES INTEGER;                                                                                                                                             ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO                                                                                                                                                         ');
    vSql.Add('  ADD PRD_CODIGO_IMENDES INTEGER;                                                                                                                                               ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO                                                                                                                                                 ');
    vSql.Add('  ADD PRDT_AMPARO_LEGAL_IMENDES BLOB;                                                                                                                                           ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO                                                                                                                                                 ');
    vSql.Add('  ADD PRDT_IPI_ENQ VARCHAR(3) /* COLLATE NONE - default */;                                                                                                                     ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_VITRINE                                                                                                                                                         ');
    vSql.Add('  ADD VIT_STATUS VARCHAR(1) /* COLLATE NONE - default */;                                                                                                                       ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_VITRINE_ITENS                                                                                                                                                   ');
    vSql.Add('  ADD VITI_ORIGEM VARCHAR(30) /* COLLATE NONE - default */;                                                                                                                     ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_VITRINE_ITENS                                                                                                                                                   ');
    vSql.Add('  ADD VITI_ID_ORIGEM INTEGER;                                                                                                                                                   ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_REPRESENTADA ADD CONSTRAINT PK_TB_REPRESENTADA_1 PRIMARY KEY (REP_EMPRESA, REP_ID) ;                                                                            ');
    vSql.Add('                                                                                                                                                                                ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL_ITEM_VEIC ADD CONSTRAINT FK_TB_NOTA_FISCAL_ITEM_VEIC_COR FOREIGN KEY (NFIV_EMPRESA, NFIV_PROD_COR) REFERENCES TB_PROD_COR (PCOR_EMPRESA, PCOR_ID);  ');
    UClassControleVersao.InserirScript(actVersao1.Caption, '1.0.0.1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao2Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_EMPRESA                                                             ');
    vSql.Add('     ADD EMP_LOGO BLOB SUB_TYPE 0 SEGMENT SIZE 80;                                  ');
    vSql.Add(' ALTER TABLE TB_USUARIO                                                             ');
    vSql.Add('     ADD USU_IMPRESSORA INTEGER,                                                    ');
    vSql.Add('     ADD USU_EMAIL_HOST VARCHAR(100),                                               ');
    vSql.Add('     ADD USU_EMAIL_PORTA VARCHAR(10),                                               ');
    vSql.Add('     ADD USU_EMAIL_LOGIN VARCHAR(100),                                              ');
    vSql.Add('     ADD USU_EMAIL_NOME VARCHAR(100),                                               ');
    vSql.Add('     ADD USU_EMAIL_SENHA VARCHAR(40),                                               ');
    vSql.Add('     ADD USU_EMAIL_ASSUNTO VARCHAR(200),                                            ');
    vSql.Add('     ADD USU_EMAIL_SSL VARCHAR(1),                                                  ');
    vSql.Add('     ADD USU_EMAIL_TSL VARCHAR(1),                                                  ');
    vSql.Add('     ADD USU_EMAIL_CONFIRMA VARCHAR(1),                                             ');
    vSql.Add('     ADD USU_EMAIL_THREAD VARCHAR(1),                                               ');
    vSql.Add('     ADD USU_EMAIL_REPLAY VARCHAR(100),                                             ');
    vSql.Add('     ADD USU_EMAIL_REPLAY_NOME VARCHAR(100);                                        ');
    vSql.Add(' CREATE TABLE TB_IMPRESSORA (                                                       ');
    vSql.Add('     IMP_ID INTEGER NOT NULL,                                                       ');
    vSql.Add('     IMP_EMPRESA INTEGER,                                                           ');
    vSql.Add('     IMP_DESCRICAO VARCHAR(50) /* COLLATE NONE - default */,                        ');
    vSql.Add('     IMP_CAMINHO VARCHAR(300) /* COLLATE NONE - default */,                         ');
    vSql.Add('     IMP_STATUS VARCHAR(1) /* COLLATE NONE - default */);                           ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_IMPRESSORA ADD CONSTRAINT PK_TB_IMPRESSORA_1 PRIMARY KEY (IMP_ID) ; ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_CADASTROS                                                  ');
    vSql.Add('     ADD EMPC_WHATSUP_IP VARCHAR(20),                                               ');
    vSql.Add('     ADD EMPC_WHATSUP_PASTA VARCHAR(500),                                           ');
    vSql.Add('     ADD EMPC_WHATSUP_PORTA VARCHAR(10),                                            ');
    vSql.Add('     ADD EMPC_WHATSUP_TIPO VARCHAR(1);                                              ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_NFE                                                        ');
    vSql.Add('     ADD EMPN_EMAIL_REPLAY VARCHAR(100),                                            ');
    vSql.Add('     ADD EMPN_EMAIL_REPLAY_NOME INTEGER;                                            ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****              Creating tables (without computed fields)               ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' CREATE TABLE RELATORIOARQUIVO (                                                    ');
    vSql.Add('     CDARQUIVO VARCHAR(20) NOT NULL /* COLLATE NONE - default */,                   ');
    vSql.Add('     CDPASTAMAE VARCHAR(20) /* COLLATE NONE - default */,                           ');
    vSql.Add('     NOME VARCHAR(60) /* COLLATE NONE - default */,                                 ');
    vSql.Add('     DESCRICAO VARCHAR(150) /* COLLATE NONE - default */,                           ');
    vSql.Add('     ARQUIVO BLOB,                                                                  ');
    vSql.Add('     EXPORTAR VARCHAR(1) /* COLLATE NONE - default */,                              ');
    vSql.Add('     PERIODO_APP VARCHAR(1) /* COLLATE NONE - default */,                           ');
    vSql.Add('     VENDEDOR_APP VARCHAR(1) /* COLLATE NONE - default */,                          ');
    vSql.Add('     CLIENTE_APP VARCHAR(1) /* COLLATE NONE - default */,                           ');
    vSql.Add('     EMPRESA_APP VARCHAR(1) /* COLLATE NONE - default */,                           ');
    vSql.Add('     ULTIMA_ALTERACAO TIMESTAMP);                                                   ');
    vSql.Add('                                                                                    ');
    vSql.Add(' CREATE TABLE RELATORIOPASTA (                                                      ');
    vSql.Add('     CDPASTA VARCHAR(20) NOT NULL /* COLLATE NONE - default */,                     ');
    vSql.Add('     CDPASTAMAE VARCHAR(20) /* COLLATE NONE - default */,                           ');
    vSql.Add('     NOME VARCHAR(50) /* COLLATE NONE - default */,                                 ');
    vSql.Add('     DESCRICAO VARCHAR(200) /* COLLATE NONE - default */,                           ');
    vSql.Add('     CCOUNT INTEGER,                                                                ');
    vSql.Add('     INVISIVEL VARCHAR(1) /* COLLATE NONE - default */);                            ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                   Creating primary key constraints                   ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' RECONNECT;                                                                         ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE RELATORIOARQUIVO ADD PRIMARY KEY (CDARQUIVO);                          ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE RELATORIOPASTA ADD PRIMARY KEY (CDPASTA);                              ');

    UClassControleVersao.InserirScript(actVersao2.Caption, '1.0.0.2', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.FDGUIxScriptDialog1Hide(Sender: TObject);
begin
//  MessageDlg('Fim da Atualização!', mtInformation, [mbOk], 0);
end;

procedure TDMControleVersao.fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
  const AMessage: string; AKind: TFDScriptOutputKind);
begin
//  FrmControleVersao.mmoSpoolPut.Lines.Add(AMessage);
//  FrmControleVersao.mmoLog.Lines.Add(AMessage);

end;

end.
