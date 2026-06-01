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
    actResetar: TAction;
    fdqryLISTA_CONTROLE_VERSAOCTR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryConexoesNOME_BANCO_DADOS: TStringField;
    fdqryConexoesUSUARIO_FIREBIRD: TStringField;
    fdqryConexoesPROTOCOLO_CONEXAO: TStringField;
    fdqryConexoesDATA_HORA_CONEXAO: TSQLTimeStampField;
    fdqryConexoesPROCESSO_REMOTO: TStringField;
    fdqryConexoesHOST_REMOTO: TStringField;
    fdqryConexoesUSUARIO_SO_REMOTO: TStringField;
    fdqryConexoesMONATTACHMENT_ID: TIntegerField;
    act260509_1: TAction;
    act260511_1: TAction;
    act260512_1: TAction;
    act260513_1: TAction;
    act260514_1: TAction;
    act260515_1: TAction;
    act260519_1: TAction;
    act260521_1: TAction;
    act260522_1: TAction;
    act260524_1: TAction;
    act260528_1: TAction;
    procedure fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
      const AMessage: string; AKind: TFDScriptOutputKind);
    procedure FDGUIxScriptDialog1Hide(Sender: TObject);
    procedure actResetarExecute(Sender: TObject);
    procedure act260509_1Execute(Sender: TObject);
    procedure act260511_1Execute(Sender: TObject);
    procedure act260512_1Execute(Sender: TObject);
    procedure act260513_1Execute(Sender: TObject);
    procedure act260514_1Execute(Sender: TObject);
    procedure act260515_1Execute(Sender: TObject);
    procedure act260519_1Execute(Sender: TObject);
    procedure act260521_1Execute(Sender: TObject);
    procedure act260522_1Execute(Sender: TObject);
    procedure act260524_1Execute(Sender: TObject);
    procedure act260528_1Execute(Sender: TObject);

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


//procedure TDMControleVersao.actVersao1Execute(Sender: TObject);
//var
//  vSql: TStringList;
//  vArqScript: string;
//begin
//  vSql := TStringList.Create;
//  try
//    vSql.Clear;
//    vSql.Add(' /******************************************************************************/    ');
//    vSql.Add(' /****                           Altering tables                            ****/    ');
//    vSql.Add(' /******************************************************************************/    ');
//    vSql.Add(' ALTER TABLE TB_PEDIDO_VENDA_CONFIG                                                  ');
//    vSql.Add('   ADD PVC_NATUREZA_OPERACAO INTEGER,                                                ');
//    vSql.Add('   ADD PVC_ARQUIVO_IMPRESSAO_CLIENTE VARCHAR(255);                                   ');
//    vSql.Add(' ALTER TABLE TB_REPRESENTADA                                                         ');
//    vSql.Add('   ADD REP_PLANO_CONTAS INTEGER;                                                     ');
//    vSql.Add(' ALTER TABLE TB_BORDERO_RECEBIMENTO DROP CONSTRAINT FK_TB_BORDERO_RECEBIMENTO_CLIEN; ');
//    vSql.Add(' ALTER TABLE TB_BORDERO_RECEBIMENTO                                                  ');
//    vSql.Add(' ADD CONSTRAINT FK_TB_BORDERO_RECEBIMENTO_REP                                        ');
//    vSql.Add(' FOREIGN KEY (BDR_EMPRESA,BDR_CLIENTE)                                               ');
//    vSql.Add(' REFERENCES TB_REPRESENTADA(REP_EMPRESA,REP_ID);                                     ');
//    UClassControleVersao.InserirScript(actVersao1.Caption, '1.0.0.1', vSql);
//  finally
//    FreeAndNil(vSql);
//  end;
//end;

procedure TDMControleVersao.act260509_1Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' ALTER TABLE TB_PEDIDO_COMPRA_CONFIG          ');
    vSql.Add('     ADD PDCC_REPETIR_PRODUTO VARCHAR(1);     ');

    UClassControleVersao.InserirScript(act260509_1.Caption, '260509_1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.act260511_1Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' ALTER TABLE TB_CLIENTE DROP CONSTRAINT FK_TB_CLIENTE_PESSOA;                       ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_RECEBIMENTO DROP CONSTRAINT FK_TB_RECEBIMENTO_CAIXA;                ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_RECEBIMENTO DROP CONSTRAINT FK_TB_RECEBIMENTO_CLIENTE;              ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_RECEBIMENTO DROP CONSTRAINT FK_TB_RECEBIMENTO_PLANO_CONTAS;         ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_RECEBIMENTO DROP CONSTRAINT FK_TB_RECEBIMENTO_VENDEDOR;             ');
    vSql.Add('                                                                                    ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' ALTER TABLE TB_APARTAMENTO                                                         ');
    vSql.Add('   ADD AP_ANDAR INTEGER;                                                            ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_HOSP_CONFIG                                                         ');
    vSql.Add('   ADD HSPC_IMAGEM_LIVRE BLOB;                                                      ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_HOSP_CONFIG                                                         ');
    vSql.Add('   ADD HSPC_IMAGEM_RESERVADO BLOB;                                                  ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_HOSP_CONFIG                                                         ');
    vSql.Add('   ADD HSPC_IMAGEM_OCUPADO BLOB;                                                    ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_HOSP_CONFIG                                                         ');
    vSql.Add('   ADD HSPC_IMAGEM_FINALIZADO BLOB;                                                 ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_HOSP_CONFIG                                                         ');
    vSql.Add('   ADD HSPC_IMAGEM_MANUTENCAO BLOB;                                                 ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL                                                         ');
    vSql.Add('   ADD NF_SUBSTITUIDA VARCHAR(1);                                                   ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_CODIGO VARCHAR(100);                                                 ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_ART VARCHAR(100);                                                    ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_INF VARCHAR(1);                                                  ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_TIPO_LOGRADOURO VARCHAR(10);                                         ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_ENDERECO VARCHAR(100);                                           ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_NUMERO VARCHAR(20);                                              ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_COMPLEMENTO VARCHAR(100);                                        ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_BAIRRO VARCHAR(50);                                              ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_TIPO_BAIRRO VARCHAR(50);                                         ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_CODIGO_MUNICIPIO VARCHAR(20);                                    ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_MUNICIPIO INTEGER;                                                   ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_UF VARCHAR(2);                                                   ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_COD_MUNICIPIO VARCHAR(20);                                       ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_MUNICIPIO VARCHAR(100);                                          ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_CODIGO_PAIS VARCHAR(20);                                         ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_PAIS VARCHAR(100);                                               ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_REFERENCIA VARCHAR(100);                                         ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_CEI VARCHAR(100);                                                    ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_PROJETO VARCHAR(100);                                                ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_MATRICULA VARCHAR(100);                                              ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_NUMERO_ENCAP VARCHAR(100);                                           ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_INSC_IMOB_FISC VARCHAR(100);                                         ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_TIPO INTEGER;                                                        ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_REFORMA_CIVIL VARCHAR(1);                                            ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_LOCAL_CONST VARCHAR(200);                                            ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_CIB INTEGER;                                                         ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_DATA_INICIO DATE;                                                    ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_OBRA_END_CEP VARCHAR(8);                                                  ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_NOTA_SERVICO                                                        ');
    vSql.Add('   ADD NS_ENTE_GOV VARCHAR(1);                                                      ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_COMPRA                                                       ');
    vSql.Add('   ADD PDC_CUSTO_TOTAL NUMERIC(15,2);                                               ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_COMPRA_CONFIG                                                ');
    vSql.Add('   ADD PDCC_REPETIR_PRODUTO VARCHAR(1);                                             ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_COMPRA_ITEM                                                  ');
    vSql.Add('   ADD PDCI_DESCONTO NUMERIC(15,2);                                                 ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_COMPRA_ITEM                                                  ');
    vSql.Add('   ADD PDCI_VALOR_ST NUMERIC(15,2);                                                 ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_COMPRA_ITEM                                                  ');
    vSql.Add('   ADD PDCI_PESO_BRUTO NUMERIC(15,4);                                               ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_COMPRA_ITEM                                                  ');
    vSql.Add('   ADD PDCI_PESO_LIQUIDO NUMERIC(15,4);                                             ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_COMPRA_ITEM                                                  ');
    vSql.Add('   ADD PDCI_METRAGEM NUMERIC(15,4);                                                 ');


    UClassControleVersao.InserirScript(act260511_1.Caption, '260511_1', vSql);
  finally
    FreeAndNil(vSql);
  end;


end;

procedure TDMControleVersao.act260512_1Execute(Sender: TObject);
var
  vSql: TStringList;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;

    vSql.Add(' /******************************************************************************/ ');
    vSql.Add(' /****                           Altering tables                            ****/ ');
    vSql.Add(' /******************************************************************************/ ');

    vSql.Add(' ALTER TABLE TB_PRODUTO ');
    vSql.Add('    ADD PRD_CUPOM_EXPRESSO VARCHAR(1) DEFAULT ''S''; ');

    vSql.Add(' UPDATE TB_PRODUTO ');
    vSql.Add(' SET PRD_CUPOM_EXPRESSO = ''S'' ');
    vSql.Add(' WHERE PRD_CUPOM_EXPRESSO IS NULL; ');

    UClassControleVersao.InserirScript(act260512_1.Caption, '260512_1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.act260513_1Execute(Sender: TObject);
var
  vSql: TStringList;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;

    vSql.Add(' /******************************************************************************/ ');
    vSql.Add(' /****                           Altering tables                            ****/ ');
    vSql.Add(' /******************************************************************************/ ');
    vSql.Add(' create index IDX_CLIENTE_EMP_STATUS_NOME                                         ');
    vSql.Add(' on TB_CLIENTE (CLI_EMPRESA, CLI_STATUS, CLI_RSOCIAL_NOME);                       ');
    vSql.Add('                                                                                  ');
    vSql.Add(' create index IDX_RECEB_EMP_CLI_STATUS_TIPO_VENC                                  ');
    vSql.Add(' on TB_RECEBIMENTO (REC_EMPRESA, REC_CLIENTE, REC_STATUS, REC_TIPO, REC_DT_VENCIMENTO); ');
    vSql.Add('                                                                                  ');
    vSql.Add(' create index IDX_CLIENTE_VEICULO_EMP_CLI                                         ');
    vSql.Add(' on TB_CLIENTE_VEICULO (CLIV_EMPRESA, CLIV_CLIENTE);                              ');
    vSql.Add('                                                                                  ');
    vSql.Add(' create index IDX_VEICULO_EMP_ID                                                  ');
    vSql.Add(' on TB_VEICULO (VEI_EMPRESA, VEI_ID);                                             ');

    UClassControleVersao.InserirScript(act260513_1.Caption, '260513_1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.act260514_1Execute(Sender: TObject);
var
  vSql: TStringList;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;

    vSql.Add(' /******************************************************************************/ ');
    vSql.Add(' /****                           Altering tables                            ****/ ');
    vSql.Add(' /******************************************************************************/ ');

    vSql.Add(' CREATE TABLE TB_BLOCO_APTO (                                      ');
    vSql.Add('     BAP_EMPRESA   INTEGER NOT NULL,                               ');
    vSql.Add('     BAP_BLOCO     INTEGER NOT NULL,                               ');
    vSql.Add('     BAP_DESCRICAO VARCHAR(50)                                     ');
    vSql.Add(' );                                                                ');
    vSql.Add('                                                                   ');

    vSql.Add(' ALTER TABLE TB_BLOCO_APTO                                         ');
    vSql.Add(' ADD CONSTRAINT PK_TB_BLOCO_APTO                                   ');
    vSql.Add(' PRIMARY KEY (BAP_EMPRESA, BAP_BLOCO);                             ');
    vSql.Add('                                                                   ');

    vSql.Add(' ALTER TABLE TB_EMPRESA                                            ');
    vSql.Add('   ADD EMP_INSC_MUNICIPAL VARCHAR(20);                             ');
    vSql.Add('                                                                   ');

    vSql.Add(' ALTER TABLE TB_HOSP_CONFIG                                        ');
    vSql.Add('   ADD HSPC_IMAGEM_BLOCO BLOB SUB_TYPE 0 SEGMENT SIZE 80;          ');
    vSql.Add('                                                                   ');

    vSql.Add(' ALTER TABLE TB_APARTAMENTO DROP AP_ANDAR;                         ');
    vSql.Add('                                                                   ');

    vSql.Add(' ALTER TABLE TB_APARTAMENTO                                        ');
    vSql.Add('   ADD AP_BLOCO INTEGER;                                           ');

    UClassControleVersao.InserirScript(act260514_1.Caption, '260514_1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.act260515_1Execute(Sender: TObject);
var
  vSql: TStringList;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/ ');
    vSql.Add(' /****                           Altering tables                            ****/ ');
    vSql.Add(' /******************************************************************************/ ');
    vSql.Add(' ALTER TABLE TB_NCM ALTER COLUMN NCM_DESCRICAO TYPE VARCHAR(2000);                 ');

    UClassControleVersao.InserirScript(act260515_1.Caption, '260515_1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.act260519_1Execute(Sender: TObject);
var
  vSql: TStringList;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/                       ');
    vSql.Add(' /****                           Altering tables                            ****/                       ');
    vSql.Add(' /******************************************************************************/                       ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' CREATE TABLE TB_ORCAMENTO_GEO (                                                                        ');
    vSql.Add('     ORC_ID INTEGER NOT NULL,                                                                           ');
    vSql.Add('     LATITUDE DECIMAL(18,8),                                                                            ');
    vSql.Add('     LONGITUDE DECIMAL(18,8),                                                                           ');
    vSql.Add('     GEO_PRECISION VARCHAR(50),                                                                         ');
    vSql.Add('     FORMATTED_ADDRESS VARCHAR(500),                                                                    ');
    vSql.Add('     GEO_STATUS VARCHAR(50) NOT NULL,                                                                   ');
    vSql.Add('     PROCESSADO_EM TIMESTAMP NOT NULL,                                                                  ');
    vSql.Add('     CONSTRAINT PK_TB_ORCAMENTO_GEO PRIMARY KEY (ORC_ID)                                                ');
    vSql.Add(' );                                                                                                     ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' CREATE TABLE TB_GEO_CACHE (                                                                            ');
    vSql.Add('     HASH VARCHAR(64) NOT NULL,                                                                         ');
    vSql.Add('     ENDERECO VARCHAR(500) NOT NULL,                                                                    ');
    vSql.Add('     LATITUDE DECIMAL(18,8),                                                                            ');
    vSql.Add('     LONGITUDE DECIMAL(18,8),                                                                           ');
    vSql.Add('     CONSTRAINT PK_TB_GEO_CACHE PRIMARY KEY (HASH)                                                      ');
    vSql.Add(' );                                                                                                     ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' ALTER TABLE TB_RECEPCAO_PEDIDO_ITEM                                                                    ');
    vSql.Add(' ADD REPI_OBSERVACAO VARCHAR(2000) CHARACTER SET NONE;                                                  ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_VENDA                                                                            ');
    vSql.Add(' ADD PEV_SEQUENCE INTEGER;                                                                              ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_VENDA                                                                            ');
    vSql.Add(' ADD PEV_MOBILE_ID VARCHAR(20);                                                                         ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' ALTER TABLE TB_RECEPCAO_PEDIDO                                                                         ');
    vSql.Add(' ADD RCP_SEQUENCE INTEGER;                                                                              ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' ALTER TABLE TB_RECEPCAO_PEDIDO                                                                         ');
    vSql.Add(' ADD RCP_MOBILE_ID VARCHAR(20);                                                                         ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' CREATE SEQUENCE GEN_RECEPCAO_PEDIDO_ID;                                                                ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' ALTER TABLE TB_RECEPCAO_PEDIDO                                                                         ');
    vSql.Add(' ALTER RCP_MOBILE_ID TYPE VARCHAR(100);                                                                 ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' /* === PRDT_PIS_ALIQ_SAI === */                                                                        ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO ADD PRDT_PIS_ALIQ_SAI_TMP NUMERIC(15,4);                                ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' UPDATE TB_PRODUTO_TRIBUTO SET PRDT_PIS_ALIQ_SAI_TMP = PRDT_PIS_ALIQ_SAI;                               ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO DROP PRDT_PIS_ALIQ_SAI;                                                 ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO ALTER COLUMN PRDT_PIS_ALIQ_SAI_TMP TO PRDT_PIS_ALIQ_SAI;                ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' /* === PRDT_PIS_ALIQ_ENT === */                                                                        ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO ADD PRDT_PIS_ALIQ_ENT_TMP NUMERIC(15,4);                                ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' UPDATE TB_PRODUTO_TRIBUTO SET PRDT_PIS_ALIQ_ENT_TMP = PRDT_PIS_ALIQ_ENT;                               ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO DROP PRDT_PIS_ALIQ_ENT;                                                 ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO ALTER COLUMN PRDT_PIS_ALIQ_ENT_TMP TO PRDT_PIS_ALIQ_ENT;                ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' /* === PRDT_CONFINS_ALIQ_SAI === */                                                                    ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO ADD PRDT_CONFINS_ALIQ_SAI_TMP NUMERIC(15,4);                            ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' UPDATE TB_PRODUTO_TRIBUTO SET PRDT_CONFINS_ALIQ_SAI_TMP = PRDT_CONFINS_ALIQ_SAI;                       ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO DROP PRDT_CONFINS_ALIQ_SAI;                                             ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO ALTER COLUMN PRDT_CONFINS_ALIQ_SAI_TMP TO PRDT_CONFINS_ALIQ_SAI;        ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' /* === PRDT_CONFINS_ALIQ_ENT === */                                                                    ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO ADD PRDT_CONFINS_ALIQ_ENT_TMP NUMERIC(15,4);                            ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' UPDATE TB_PRODUTO_TRIBUTO SET PRDT_CONFINS_ALIQ_ENT_TMP = PRDT_CONFINS_ALIQ_ENT;                       ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO DROP PRDT_CONFINS_ALIQ_ENT;                                             ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO ALTER COLUMN PRDT_CONFINS_ALIQ_ENT_TMP TO PRDT_CONFINS_ALIQ_ENT;        ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add('                                                                                                        ');
    vSql.Add(' /* === PRDT_ICMS_MOD_BC === */                                                                         ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO ADD PRDT_ICMS_MOD_BC_TMP INTEGER;                                       ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' UPDATE TB_PRODUTO_TRIBUTO SET PRDT_ICMS_MOD_BC_TMP = CAST(PRDT_ICMS_MOD_BC AS INTEGER);                ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO DROP PRDT_ICMS_MOD_BC;                                                  ');
    vSql.Add(' COMMIT;                                                                                                ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO ALTER COLUMN PRDT_ICMS_MOD_BC_TMP TO PRDT_ICMS_MOD_BC;                  ');
    vSql.Add(' COMMIT;                                                                                                ');

    UClassControleVersao.InserirScript(act260519_1.Caption, '260519_1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.act260521_1Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try

    vSql.Add(' /* ==========================================================================                                         ');
    vSql.Add('    TB_DASH_BOARD - estrutura da tabela de configuração do Dashboard                                                   ');
    vSql.Add('    Rodar UMA VEZ no banco. Depois disso, o sistema gerencia sozinho.                                                  ');
    vSql.Add('    ========================================================================== */                                      ');
    vSql.Add('                                                                                                                       ');
    vSql.Add(' CREATE TABLE TB_DASH_BOARD (                                                                                          ');
    vSql.Add('     DSH_EMPRESA           INTEGER NOT NULL,                                                                           ');
    vSql.Add('     DSH_USUARIO           INTEGER NOT NULL,                                                                           ');
    vSql.Add('     DSH_TIPO_FILTRO_REC   VARCHAR(1) DEFAULT ''D'',   /* D=Dias, M=Meses */                                           ');
    vSql.Add('     DSH_VALOR_FILTRO_REC  INTEGER    DEFAULT 0,                                                                       ');
    vSql.Add('     DSH_TIPO_FILTRO_PAG   VARCHAR(1) DEFAULT ''D'',                                                                   ');
    vSql.Add('     DSH_VALOR_FILTRO_PAG  INTEGER    DEFAULT 0,                                                                       ');
    vSql.Add('     DSH_TIPO_FILTRO_FAT   VARCHAR(1) DEFAULT ''D'',                                                                   ');
    vSql.Add('     DSH_VALOR_FILTRO_FAT  INTEGER    DEFAULT 0,                                                                       ');
    vSql.Add('     DSH_PADRAO            VARCHAR(1) DEFAULT ''N'',   /* S = config padrão p/ outros usuários */                      ');
    vSql.Add('     DSH_ABERTO            VARCHAR(1) DEFAULT ''S'',   /* S = abrir dashboard ao iniciar sistema */                    ');
    vSql.Add('     DSH_LAYOUT_PADRAO     BLOB SUB_TYPE 0 SEGMENT SIZE 80,                                                            ');
    vSql.Add('     DSH_LAYOUT_ATUAL      BLOB SUB_TYPE 0 SEGMENT SIZE 80,                                                            ');
    vSql.Add('                                                                                                                       ');
    vSql.Add('     CONSTRAINT PK_TB_DASH_BOARD PRIMARY KEY (DSH_EMPRESA, DSH_USUARIO)                                                ');
    vSql.Add(' );                                                                                                                    ');
    vSql.Add('                                                                                                                       ');
    vSql.Add(' COMMIT;                                                                                                               ');

    UClassControleVersao.InserirScript(act260521_1.Caption, '260521_1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.act260522_1Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/          ');
    vSql.Add(' /****                           Altering tables                            ****/          ');
    vSql.Add(' /******************************************************************************/          ');
    vSql.Add(' ALTER TABLE TB_ORDEM_SERVICO DROP CONSTRAINT FK_TB_ORDEM_SERVICO_TECNICO;                 ');
    vSql.Add(' ALTER TABLE TB_ORDEM_SERVICO DROP CONSTRAINT FK_TB_ORDEM_SERVICO_CLIENTE;                 ');

    UClassControleVersao.InserirScript(act260521_1.Caption, '260521_1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.act260524_1Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/          ');
    vSql.Add(' /****                           Altering tables                            ****/          ');
    vSql.Add(' /******************************************************************************/          ');
    vSql.Add(' ALTER TABLE TB_EMPRESA                                                                    ');
    vSql.Add('     ADD EMP_PRINCIPAL VARCHAR(1);                                                         ');

    UClassControleVersao.InserirScript(act260524_1.Caption, '260524_1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.act260528_1Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                   Dropping foreign key constraints                   ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_ORDEM_SERVICO DROP CONSTRAINT FK_TB_ORDEM_SERVICO_CLIENTE;          ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_ORDEM_SERVICO DROP CONSTRAINT FK_TB_ORDEM_SERVICO_TECNICO;          ');
    vSql.Add('                                                                                    ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add(' /****                           Altering tables                            ****/   ');
    vSql.Add(' /******************************************************************************/   ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_FECHAMENTO_CAIXA_CONFIG                                             ');
    vSql.Add('   ADD FCG_ABRIR_GAVETA VARCHAR(1);                                                 ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_FECHAMENTO_CAIXA_CONFIG                                             ');
    vSql.Add('   ADD FCG_CONTA_CAIXA INTEGER;                                                     ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_FECHAMENTO_CAIXA_CONFIG                                             ');
    vSql.Add('   ADD FCG_CAIXA_FILIAL VARCHAR(1);                                                 ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_VENDA DROP PEV_SEQUENCE;                                     ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_VENDA DROP PEV_MOBILE_ID;                                    ');
    vSql.Add('                                                                                    ');
    vSql.Add(' ALTER TABLE TB_PRODUTO_TRIBUTO                                                     ');
    vSql.Add('   ADD PRDT_LC224_2025 VARCHAR(1) DEFAULT ''N'';                                    ');

    UClassControleVersao.InserirScript(act260528_1.Caption, '260528_1', vSql);
  finally
    FreeAndNil(vSql);
  end;

end;

procedure TDMControleVersao.actResetarExecute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/          ');
    vSql.Add(' /****                           Altering tables                            ****/          ');
    vSql.Add(' /******************************************************************************/          ');
    vSql.Add(' CREATE INDEX IDX_NFN_LIMPEZA                                                              ');
    vSql.Add(' ON TB_NOTA_FISCAL_NUMERO (NFN_EMPRESA, NFN_MODELO, NFN_SERIE, NFN_AMBIENTE, NFN_NUMERO);  ');
    vSql.Add(' COMMIT;                                                                                   ');
    vSql.Add('    DELETE FROM TB_NOTA_FISCAL_NUMERO T1                                                   ');
    vSql.Add('WHERE EXISTS (                                                                             ');
    vSql.Add('    SELECT 1                                                                               ');
    vSql.Add('    FROM TB_NOTA_FISCAL_NUMERO T2                                                          ');
    vSql.Add('    WHERE T2.NFN_EMPRESA  = T1.NFN_EMPRESA                                                 ');
    vSql.Add('      AND T2.NFN_MODELO   = T1.NFN_MODELO                                                  ');
    vSql.Add('      AND T2.NFN_SERIE    = T1.NFN_SERIE                                                   ');
    vSql.Add('      AND T2.NFN_AMBIENTE = T1.NFN_AMBIENTE                                                ');
    vSql.Add('      AND T2.NFN_NUMERO   > T1.NFN_NUMERO                                                  ');
    vSql.Add(');                                                                                         ');

    UClassControleVersao.InserirScript(actResetar.Caption, 'Resetar', vSql);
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
