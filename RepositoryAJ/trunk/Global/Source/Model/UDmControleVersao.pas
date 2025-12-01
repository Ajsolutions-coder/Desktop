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
    actVersao3: TAction;
    actVersao4: TAction;
    actVersao5: TAction;
    actVersao6: TAction;
    actVersao7: TAction;
    actVersao8: TAction;
    actVersao9: TAction;
    actVersao10: TAction;
    actVersao11: TAction;
    procedure fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
      const AMessage: string; AKind: TFDScriptOutputKind);
    procedure FDGUIxScriptDialog1Hide(Sender: TObject);
    procedure actVersao2Execute(Sender: TObject);
    procedure actVersao1Execute(Sender: TObject);
    procedure actVersao3Execute(Sender: TObject);
    procedure actVersao4Execute(Sender: TObject);
    procedure actVersao5Execute(Sender: TObject);
    procedure actVersao6Execute(Sender: TObject);
    procedure actVersao7Execute(Sender: TObject);
    procedure actVersao8Execute(Sender: TObject);
    procedure actVersao9Execute(Sender: TObject);
    procedure actVersao10Execute(Sender: TObject);
    procedure actVersao11Execute(Sender: TObject);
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

procedure TDMControleVersao.actVersao10Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add('                                                                                     ');
    vSql.Add(' CREATE TABLE TB_LOCACAO (                                                           ');
    vSql.Add('    PEV_EMPRESA INTEGER NOT NULL,                                                    ');
    vSql.Add('    PEV_ID INTEGER NOT NULL,                                                         ');
    vSql.Add('    PEV_DT_EMISSAO DATE,                                                             ');
    vSql.Add('    PEV_CLIENTE INTEGER,                                                             ');
    vSql.Add('    PEV_VENDEDOR INTEGER,                                                            ');
    vSql.Add('    PEV_OBSERVACAO VARCHAR(2000),                                                    ');
    vSql.Add('    PEV_DT_LANCAMENTO TIMESTAMP,                                                     ');
    vSql.Add('    PEV_USUARIO INTEGER,                                                             ');
    vSql.Add('    PEV_SUB_TOTAL NUMERIC(15,2),                                                     ');
    vSql.Add('    PEV_VALOR_TOTAL NUMERIC(15,2),                                                   ');
    vSql.Add('    PEV_VALOR_DESCONTO NUMERIC(15,2),                                                ');
    vSql.Add('    PEV_VALOR_ACRESCIMO NUMERIC(15,2),                                               ');
    vSql.Add('    PEV_STATUS VARCHAR(1) NOT NULL,                                                  ');
    vSql.Add('    PEV_FORMA_PAGAMENTO INTEGER,                                                     ');
    vSql.Add('    PEV_QTDE_ITENS INTEGER,                                                          ');
    vSql.Add('    PEV_VALOR_COMISSAO NUMERIC(15,2),                                                ');
    vSql.Add('    PEV_COD_PED_CLIENTE VARCHAR(20),                                                 ');
    vSql.Add('    PEV_COD_PED_VENDEDOR VARCHAR(20),                                                ');
    vSql.Add('    PEV_DT_FATURAMENTO DATE,                                                         ');
    vSql.Add('    PEV_DT_ENTREGA DATE,                                                             ');
    vSql.Add('    PEV_AJUSTE NUMERIC(15,2),                                                        ');
    vSql.Add('    PEV_COMISSAO NUMERIC(15,2),                                                      ');
    vSql.Add('    PEV_TIPO_FRETE INTEGER,                                                          ');
    vSql.Add('    PEV_TRANSPORTADOR INTEGER,                                                       ');
    vSql.Add('    PEV_MENSAGEM_ALERTA BLOB,                                                        ');
    vSql.Add('    PEV_LIMITE_CREDITO NUMERIC(15,2),                                                ');
    vSql.Add('    PEV_LIMITE_DISPONIVEL NUMERIC(15,2),                                             ');
    vSql.Add('    PEV_LIMITE_UTILIZADO NUMERIC(15,2),                                              ');
    vSql.Add('    PEV_DT_SAIDA DATE,                                                               ');
    vSql.Add('    PEV_VOLUME INTEGER,                                                              ');
    vSql.Add('    PEV_TOTAL_NOTA NUMERIC(15,2),                                                    ');
    vSql.Add('    PEV_NOTA_FISCAL INTEGER,                                                         ');
    vSql.Add('    PEV_RECEPCAO_PEDIDO INTEGER,                                                     ');
    vSql.Add('    PEV_VALOR_RECEBER_AVISTA NUMERIC(15,2),                                          ');
    vSql.Add('    PEV_VALOR_RECEBER_APRAZO NUMERIC(15,2),                                          ');
    vSql.Add('    PEV_VALOR_RECEBIDO_DINHEIRO NUMERIC(15,2),                                       ');
    vSql.Add('    PEV_VALOR_RECEBIDO_CARTAO NUMERIC(15,2),                                         ');
    vSql.Add('    PEV_VALOR_RECEBIDO_CHEQUE NUMERIC(15,2),                                         ');
    vSql.Add('    PEV_VALOR_RECEBIDO_CREDITO NUMERIC(15,2),                                        ');
    vSql.Add('    PEV_VALOR_TOTAL_RECEBIDO NUMERIC(15,2),                                          ');
    vSql.Add('    PEV_NATUREZA_OPERACAO INTEGER,                                                   ');
    vSql.Add('    PEV_VALOR_IMPOSTO NUMERIC(15,2),                                                 ');
    vSql.Add('    PEV_TABELA_PRECO INTEGER,                                                        ');
    vSql.Add('    PEV_PESO_LIQUIDO NUMERIC(15,2),                                                  ');
    vSql.Add('    PEV_PESO_BRUTO NUMERIC(15,2),                                                    ');
    vSql.Add('    PEV_METRAGEM_CUBICA NUMERIC(15,2),                                               ');
    vSql.Add('    PEV_ACRESC_DESC_NF VARCHAR(1),                                                   ');
    vSql.Add('    PEV_TIPO_DESCONTO VARCHAR(1),                                                    ');
    vSql.Add('    PEV_DESCONTO NUMERIC(15,2),                                                      ');
    vSql.Add('    PEV_VALOR_DESC_RAT NUMERIC(15,2),                                                ');
    vSql.Add('    PEV_CONFERENTE INTEGER,                                                          ');
    vSql.Add('    PEV_EMBALADOR INTEGER,                                                           ');
    vSql.Add('    PEV_PEDIDO_TABLET INTEGER,                                                       ');
    vSql.Add('    PEV_CARGA INTEGER,                                                               ');
    vSql.Add('    PEV_PLACA VARCHAR(8),                                                            ');
    vSql.Add('    PEV_PLACA_UF VARCHAR(2),                                                         ');
    vSql.Add('    PEV_DESTACAR_TRANSP VARCHAR(1),                                                  ');
    vSql.Add('    PEV_CARGA_ORDEM INTEGER,                                                         ');
    vSql.Add('    PEV_SELECIONADO VARCHAR(1),                                                      ');
    vSql.Add('    PEV_SEL_IMPRESSAO VARCHAR(1),                                                    ');
    vSql.Add('    PEV_CAIXA INTEGER,                                                               ');
    vSql.Add('    PEV_ORDEM_SERVICO INTEGER,                                                       ');
    vSql.Add('    PEV_USUARIO_LIBERACAO INTEGER,                                                   ');
    vSql.Add('    PEV_DT_LIBERACAO TIMESTAMP,                                                      ');
    vSql.Add('    PEV_SENHA_LIBERACAO INTEGER,                                                     ');
    vSql.Add('    PEV_DT_CANCELAMENTO DATE,                                                        ');
    vSql.Add('    PEV_DESP_ACESSORIA NUMERIC(15,2),                                                ');
    vSql.Add('    PEV_TIPO_ACRESCIMO VARCHAR(1),                                                   ');
    vSql.Add('    PEV_ACRESCIMO NUMERIC(15,2),                                                     ');
    vSql.Add('    PEV_VALOR_CUSTO_MEDIO NUMERIC(15,2),                                             ');
    vSql.Add('    PEV_SALDO_FLEX NUMERIC(15,2),                                                    ');
    vSql.Add('    PEV_PRECO_VENDA_CUSTO VARCHAR(1),                                                ');
    vSql.Add('    PEV_RNTRC VARCHAR(20),                                                           ');
    vSql.Add('    PEV_CALCULO_DOLLAR_NET VARCHAR(1),                                               ');
    vSql.Add('    PEV_OBS_NOTA VARCHAR(2000),                                                      ');
    vSql.Add('    PEV_ALTERAR_VOLUME VARCHAR(1),                                                   ');
    vSql.Add('    PEV_ENDERECO_ENTREGA INTEGER,                                                    ');
    vSql.Add('    PEV_ENDERECO_COBRANCA INTEGER,                                                   ');
    vSql.Add('    PEV_ORIGEM VARCHAR(20),                                                          ');
    vSql.Add('    PEV_ID_ORIGEM INTEGER,                                                           ');
    vSql.Add('    PEV_DESPESAS_FRETE NUMERIC(15,2),                                                ');
    vSql.Add('    PEV_VALOR_DESP_FRETE NUMERIC(15,2),                                              ');
    vSql.Add('    PEV_SUPERVISOR INTEGER,                                                          ');
    vSql.Add('    PEV_CLASSIFICACAO INTEGER,                                                       ');
    vSql.Add('    PEV_TOTAL_GERAL NUMERIC(15,2),                                                   ');
    vSql.Add('    PEV_VALOR_IPI NUMERIC(15,2),                                                     ');
    vSql.Add('    PEV_VALOR_ST NUMERIC(15,2),                                                      ');
    vSql.Add('    PEV_PEDIDOS_CLIENTE VARCHAR(200),                                                ');
    vSql.Add('    PEV_PEDIDOS_VENDEDOR VARCHAR(200),                                               ');
    vSql.Add('    PEV_PEDIDO_UNIFICADO INTEGER,                                                    ');
    vSql.Add('    PEV_NUMERACAO VARCHAR(60),                                                       ');
    vSql.Add('    PEV_MARCA VARCHAR(60),                                                           ');
    vSql.Add('    PEV_ESPECIE VARCHAR(60),                                                         ');
    vSql.Add('    PEV_REDESPACHO INTEGER,                                                          ');
    vSql.Add('    PEV_TIPO_FRETE_RED INTEGER,                                                      ');
    vSql.Add('    PEV_DIAS_DESCARGA INTEGER,                                                       ');
    vSql.Add('    PEV_COMISSAO_SUPERVISOR NUMERIC(15,2),                                           ');
    vSql.Add('    PEV_VALOR_COMISSAO_SUPERVISOR NUMERIC(15,2),                                     ');
    vSql.Add('    PEV_IMPORTADO VARCHAR(1),                                                        ');
    vSql.Add('    PEV_SEPARADOR INTEGER,                                                           ');
    vSql.Add('    PEV_RELATO_CLIENTE VARCHAR(500),                                                 ');
    vSql.Add('    PEV_RELATO_TECNICO VARCHAR(500),                                                 ');
    vSql.Add('    PEV_RSOCIAL_NOME VARCHAR(100),                                                   ');
    vSql.Add('    PEV_FANTASIA_APELIDO VARCHAR(100),                                               ');
    vSql.Add('    PEV_ENDERECO VARCHAR(100),                                                       ');
    vSql.Add('    PEV_NUMERO VARCHAR(10),                                                          ');
    vSql.Add('    PEV_BAIRRO VARCHAR(50),                                                          ');
    vSql.Add('    PEV_CIDADE VARCHAR(30),                                                          ');
    vSql.Add('    PEV_CNPJ_CPF VARCHAR(14),                                                        ');
    vSql.Add('    PEV_IE_RG VARCHAR(18),                                                           ');
    vSql.Add('    PEV_TELEFONE VARCHAR(20),                                                        ');
    vSql.Add('    PEV_UF VARCHAR(2),                                                               ');
    vSql.Add('    PEV_CEP VARCHAR(10),                                                             ');
    vSql.Add('    PEV_DESCONTO_FORMA_PAG NUMERIC(15,4),                                            ');
    vSql.Add('    PEV_ACRESCIMO_FORMA_PAG NUMERIC(15,4),                                           ');
    vSql.Add('    PEV_INTERMEDIADOR INTEGER,                                                       ');
    vSql.Add('    PEV_SETOR_MOV INTEGER,                                                           ');
    vSql.Add('    PEV_DT_EMBALAGEM DATE,                                                           ');
    vSql.Add('    PEV_GERADO_NF VARCHAR(1),                                                        ');
    vSql.Add('    PEV_COD_TECNICO INTEGER,                                                         ');
    vSql.Add('    PEV_COMISSAO_TECNICO NUMERIC(15,2),                                              ');
    vSql.Add('    PEV_VALOR_IRRF NUMERIC(15,2),                                                    ');
    vSql.Add('    PEV_CONSIGNADO VARCHAR(1),                                                       ');
    vSql.Add('    PEV_SEPARADOR_DEPOSITO INTEGER,                                                  ');
    vSql.Add('    PEV_REPRESENTADA INTEGER);                                                       ');
    vSql.Add('                                                                                     ');
    vSql.Add(' CREATE TABLE TB_LOCACAO_ITEM (                                                      ');
    vSql.Add('    PEVI_EMPRESA INTEGER NOT NULL,                                                   ');
    vSql.Add('    PEVI_PEDIDO_VENDA INTEGER NOT NULL,                                              ');
    vSql.Add('    PEVI_SEQUENCIA INTEGER NOT NULL,                                                 ');
    vSql.Add('    PEVI_PRODUTO INTEGER,                                                            ');
    vSql.Add('    PEVI_QUANTIDADE NUMERIC(15,6),                                                   ');
    vSql.Add('    PEVI_UN_VENDA VARCHAR(4),                                                        ');
    vSql.Add('    PEVI_VALOR_UNITARIO NUMERIC(15,4),                                               ');
    vSql.Add('    PEVI_VALOR_DESCONTO NUMERIC(15,4),                                               ');
    vSql.Add('    PEVI_VALOR_TOTAL NUMERIC(15,4),                                                  ');
    vSql.Add('    PEVI_VALOR_ACRESCIMO NUMERIC(15,4),                                              ');
    vSql.Add('    PEVI_VALOR_FRETE NUMERIC(15,4),                                                  ');
    vSql.Add('    PEVI_QTDE_ESTOQUE NUMERIC(15,6),                                                 ');
    vSql.Add('    PEVI_GRADE INTEGER,                                                              ');
    vSql.Add('    PEVI_SUB_TOTAL NUMERIC(15,4),                                                    ');
    vSql.Add('    PEVI_VALOR_COMISSAO NUMERIC(15,4),                                               ');
    vSql.Add('    PEVI_DESCRICAO VARCHAR(100),                                                     ');
    vSql.Add('    PEVI_DESCONTO NUMERIC(15,4),                                                     ');
    vSql.Add('    PEVI_ACRESCIMO NUMERIC(15,4),                                                    ');
    vSql.Add('    PEVI_COMISSAO NUMERIC(15,2),                                                     ');
    vSql.Add('    PEVI_FRETE NUMERIC(15,2),                                                        ');
    vSql.Add('    PEVI_FATOR_CONVERSAO VARCHAR(1),                                                 ');
    vSql.Add('    PEVI_QTDE_CONVERSAO NUMERIC(15,4),                                               ');
    vSql.Add('    PEVI_TIPO_PRODUTO VARCHAR(1),                                                    ');
    vSql.Add('    PEVI_VALOR_UNITARIO_NF NUMERIC(15,4),                                            ');
    vSql.Add('    PEVI_VALOR_TOTAL_NF NUMERIC(15,4),                                               ');
    vSql.Add('    PEVI_SELECIONADO VARCHAR(1),                                                     ');
    vSql.Add('    PEVI_DESC_RATEADO NUMERIC(15,4),                                                 ');
    vSql.Add('    PEVI_ACRESC_RATEADO NUMERIC(15,4),                                               ');
    vSql.Add('    PEVI_TIPO_DESCONTO VARCHAR(1),                                                   ');
    vSql.Add('    PEVI_TIPO_ACRESCIMO VARCHAR(1),                                                  ');
    vSql.Add('    PEVI_METRAGEM NUMERIC(15,4),                                                     ');
    vSql.Add('    PEVI_PESO_BRUTO NUMERIC(15,4),                                                   ');
    vSql.Add('    PEVI_PESO_LIQUIDO NUMERIC(15,4),                                                 ');
    vSql.Add('    PEVI_TABELA_PRECO INTEGER,                                                       ');
    vSql.Add('    PEVI_TIPO_TABELA_PRECO VARCHAR(1),                                               ');
    vSql.Add('    PEVI_TABELA_PRECO_DESC_ACRE NUMERIC(15,2),                                       ');
    vSql.Add('    PEVI_QUANTIDADE_ENTREGUE NUMERIC(15,6),                                          ');
    vSql.Add('    PEVI_APLICA_DESCONTO VARCHAR(1),                                                 ');
    vSql.Add('    PEVI_OBSERVACAO VARCHAR(2000),                                                   ');
    vSql.Add('    PEVI_DESP_ACESSORIA DECIMAL(15,4),                                               ');
    vSql.Add('    PEVI_UNITARIO_FLEX NUMERIC(15,4),                                                ');
    vSql.Add('    PEVI_TOTAL_FLEX NUMERIC(15,4),                                                   ');
    vSql.Add('    PEVI_SALDO_FLEX NUMERIC(15,4),                                                   ');
    vSql.Add('    PEVI_VALOR_DOLLAR_UN NUMERIC(15,4),                                              ');
    vSql.Add('    PEVI_VALOR_DOLLAR NUMERIC(15,4),                                                 ');
    vSql.Add('    PEVI_DOLLAR_ATUAL NUMERIC(15,4),                                                 ');
    vSql.Add('    PEVI_TX_IMP NUMERIC(15,4),                                                       ');
    vSql.Add('    PEVI_QUANTIDADE_ETIQUETA INTEGER,                                                ');
    vSql.Add('    PEVI_QUANTIDADE_ETIQUETA_CX INTEGER,                                             ');
    vSql.Add('    PEVI_FATOR_VOLUME VARCHAR(1),                                                    ');
    vSql.Add('    PEVI_VOLUME INTEGER,                                                             ');
    vSql.Add('    PEVI_VOLUME_ITEM INTEGER,                                                        ');
    vSql.Add('    PEVI_LIMITE_DESCONTO NUMERIC(15,2),                                              ');
    vSql.Add('    PEVI_COMISSAO_SUPERVISOR NUMERIC(15,2),                                          ');
    vSql.Add('    PEVI_VALOR_COMISSAO_SUPERVISOR NUMERIC(15,4),                                    ');
    vSql.Add('    PEVI_STATUS VARCHAR(1),                                                          ');
    vSql.Add('    PEVI_COD_DIGITADO VARCHAR(20),                                                   ');
    vSql.Add('    PEVI_CUSTO NUMERIC(15,4),                                                        ');
    vSql.Add('    PEVI_DESCONTO_FORMA_PAG NUMERIC(15,4),                                           ');
    vSql.Add('    PEVI_ACRESCIMO_FORMA_PAG NUMERIC(15,4),                                          ');
    vSql.Add('    PEVI_RECALCULAR_DESC VARCHAR(1),                                                 ');
    vSql.Add('    PEVI_RECALCULAR_ACRE VARCHAR(1),                                                 ');
    vSql.Add('    PEVI_VALOR_DESCONTO_FORMA NUMERIC(15,4),                                         ');
    vSql.Add('    PEVI_VALOR_ACRESCIMO_FORMA NUMERIC(15,4),                                        ');
    vSql.Add('    PEVI_SETOR_MOV INTEGER,                                                          ');
    vSql.Add('    PEVI_REFERENCIA VARCHAR(20),                                                     ');
    vSql.Add('    PEVI_VALOR_FRETE_RAT NUMERIC(15,4),                                              ');
    vSql.Add('    PEVI_CONSGNADO_DEVOL NUMERIC(15,2));                                             ');
    vSql.Add('                                                                                     ');
    vSql.Add('    ALTER TABLE TB_LOCACAO ADD CONSTRAINT PK_TB_LOCACAO PRIMARY KEY (PEV_EMPRESA, PEV_ID); ');
    vSql.Add('    ALTER TABLE TB_LOCACAO_ITEM ADD CONSTRAINT PK_TB_LOCACAO_ITEM_1 PRIMARY KEY (PEVI_EMPRESA, PEVI_PEDIDO_VENDA, PEVI_SEQUENCIA); ');
    UClassControleVersao.InserirScript(actVersao10.Caption, '1.0.0.10', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao11Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' ALTER TABLE TB_FORMA_PAGTO                                                          ');
    vSql.Add('    ADD FPG_IMAGEM BLOB SUB_TYPE 0 SEGMENT SIZE 80;                                  ');
    UClassControleVersao.InserirScript(actVersao11.Caption, '1.0.0.11', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao1Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' ALTER TABLE TB_PEDIDO_VENDA_CONFIG                                                  ');
    vSql.Add('   ADD PVC_NATUREZA_OPERACAO INTEGER,                                                ');
    vSql.Add('   ADD PVC_ARQUIVO_IMPRESSAO_CLIENTE VARCHAR(255);                                   ');
    vSql.Add(' ALTER TABLE TB_REPRESENTADA                                                         ');
    vSql.Add('   ADD REP_PLANO_CONTAS INTEGER;                                                     ');
    vSql.Add(' ALTER TABLE TB_BORDERO_RECEBIMENTO DROP CONSTRAINT FK_TB_BORDERO_RECEBIMENTO_CLIEN; ');
    vSql.Add(' ALTER TABLE TB_BORDERO_RECEBIMENTO                                                  ');
    vSql.Add(' ADD CONSTRAINT FK_TB_BORDERO_RECEBIMENTO_REP                                        ');
    vSql.Add(' FOREIGN KEY (BDR_EMPRESA,BDR_CLIENTE)                                               ');
    vSql.Add(' REFERENCES TB_REPRESENTADA(REP_EMPRESA,REP_ID);                                     ');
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
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' CREATE TABLE TB_TRANSPORTADOR_CONFIG (                                              ');
    vSql.Add('    TRAC_EMPRESA INTEGER,                                                            ');
    vSql.Add('    TRAC_VALIDAR_CAMPOS VARCHAR(1));                                                 ');
    UClassControleVersao.InserirScript(actVersao2.Caption, '1.0.0.2', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao3Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add('  ALTER TABLE TB_IMPRESSAO                                   ');
    vSql.Add('    ADD IMP_IMPRESSORA INTEGER;                              ');
    vSql.Add('                                                             ');
    vSql.Add('  ALTER TABLE TB_IMPRESSAO                                   ');
    vSql.Add('    ADD IMP_DIALOG VARCHAR(1);                               ');
    vSql.Add('                                                             ');
    vSql.Add('  ALTER TABLE TB_IMPRESSAO                                   ');
    vSql.Add('    ADD IMP_PREVIEW VARCHAR(1);                              ');
    UClassControleVersao.InserirScript(actVersao3.Caption, '1.0.0.3', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao4Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add('  ALTER TABLE TB_EMPRESA                                                             ');
    vSql.Add('    ADD EMP_MENSAGEM_DANFE VARCHAR(100);                                             ');
    UClassControleVersao.InserirScript(actVersao4.Caption, '1.0.0.4', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao5Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add('  ALTER TABLE TB_GONDOLA                                                             ');
    vSql.Add('    ADD GDL_VARIACAO INTEGER;                                                        ');
    vSql.Add('                                                                                     ');
    vSql.Add('  ALTER TABLE TB_GONDOLA                                                             ');
    vSql.Add('    ADD GDL_PRECO_VENDA NUMERIC(15,4);                                               ');
    UClassControleVersao.InserirScript(actVersao5.Caption, '1.0.0.5', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao6Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_NFE                                                         ');
    vSql.Add('   ADD EMPN_VERSAO_QRCODE VARCHAR(10) /* COLLATE NONE - default */;                  ');
    vSql.Add('                                                                                     ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_NFE                                                         ');
    vSql.Add('   ADD EMPN_VERSAO_NFCE VARCHAR(10) /* COLLATE NONE - default */;                    ');
    vSql.Add('                                                                                     ');
    vSql.Add(' ALTER TABLE TB_EMP_CONF_NFE                                                         ');
    vSql.Add('   ADD EMPN_VERSAO_NFE VARCHAR(10) /* COLLATE NONE - default */;                     ');

    UClassControleVersao.InserirScript(actVersao6.Caption, '1.0.0.6', vSql);
  finally
    FreeAndNil(vSql);
  end;


end;

procedure TDMControleVersao.actVersao7Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' ALTER TABLE TB_GONDOLA                                                              ');
    vSql.Add('     ADD GDL_PEDIDO_VENDA INTEGER,                                                   ');
    vSql.Add('     ADD GDL_NOTA_FISCAL INTEGER;                                                    ');
    UClassControleVersao.InserirScript(actVersao7.Caption, '1.0.0.7', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao8Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' ALTER TABLE TB_NOTA_FISCAL DROP CONSTRAINT FK_TB_NOTA_FISCAL_PRE_VENDA;             ');
    UClassControleVersao.InserirScript(actVersao8.Caption, '1.0.0.8', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao9Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' /****                           Altering tables                            ****/    ');
    vSql.Add(' /******************************************************************************/    ');
    vSql.Add(' ALTER TABLE TB_ECF                                                                  ');
    vSql.Add('    ADD ECF_PDV_NOVO VARCHAR(1);                                                     ');
    UClassControleVersao.InserirScript(actVersao9.Caption, '1.0.0.9', vSql);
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
