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
    actVersao1010: TAction;
    actVersao1011: TAction;
    actVersao1012: TAction;
    procedure fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
      const AMessage: string; AKind: TFDScriptOutputKind);
    procedure FDGUIxScriptDialog1Hide(Sender: TObject);
    procedure actVersao1010Execute(Sender: TObject);
    procedure actVersao1011Execute(Sender: TObject);
    procedure actVersao1012Execute(Sender: TObject);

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

procedure TDMControleVersao.actVersao1010Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;

    // Passo 1: Adicionar a nova coluna
    vSql.Add('ALTER TABLE TB_PRODUTO_TRIBUTO');
    vSql.Add('ADD PRDT_ICMS_MOD_BC_NEW INTEGER;');

    // Passo 2: Preencher a nova coluna com a conversão da coluna antiga
    vSql.Add('UPDATE TB_PRODUTO_TRIBUTO');
    vSql.Add('SET PRDT_ICMS_MOD_BC_NEW = CAST(PRDT_ICMS_MOD_BC AS INTEGER)');
    vSql.Add('WHERE PRDT_ICMS_MOD_BC IS NOT NULL;');

    // Passo 3: Limpar a coluna antiga para valores não convertíveis
    vSql.Add('UPDATE TB_PRODUTO_TRIBUTO');
    vSql.Add('SET PRDT_ICMS_MOD_BC = NULL');

    // Passo 4: Remover a coluna antiga
    vSql.Add('ALTER TABLE TB_PRODUTO_TRIBUTO');
    vSql.Add('DROP COLUMN PRDT_ICMS_MOD_BC;');

    // Passo 5: Renomear a nova coluna para o nome da coluna antiga
    vSql.Add('ALTER TABLE TB_PRODUTO_TRIBUTO');
    vSql.Add('RENAME COLUMN PRDT_ICMS_MOD_BC_NEW TO PRDT_ICMS_MOD_BC;');
    UClassControleVersao.InserirScript(actVersao1010.Caption, '1.0.1.0', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao1011Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;

    // Passo 1: Adicionar a nova coluna
    vSql.Add('-- PRODUTO                                                        ');
    vSql.Add('create index idx_produto_empresa_id                               ');
    vSql.Add('on tb_produto (prd_empresa, prd_id);                              ');
    vSql.Add('                                                                  ');
    vSql.Add('-- NF ITEM                                                        ');
    vSql.Add('create index idx_nfi_empresa_produto                              ');
    vSql.Add('on tb_nota_fiscal_item (nfi_empresa, nfi_produto);                ');
    vSql.Add('                                                                  ');
    vSql.Add('create index idx_nfi_empresa_nf                                   ');
    vSql.Add('on tb_nota_fiscal_item (nfi_empresa, nfi_nota_fiscal);            ');
    vSql.Add('                                                                  ');
    vSql.Add('-- NF                                                             ');
    vSql.Add('create index idx_nf_empresa_id                                    ');
    vSql.Add('on tb_nota_fiscal (nf_empresa, nf_id);                            ');
    vSql.Add('                                                                  ');
    vSql.Add('create index idx_nf_data                                          ');
    vSql.Add('on tb_nota_fiscal (nf_dt_emissao);                                ');
    vSql.Add('                                                                  ');
    vSql.Add('create index idx_nf_modelo                                        ');
    vSql.Add('on tb_nota_fiscal (nf_modelo);                                    ');
    vSql.Add('                                                                  ');
    vSql.Add('-- NFC ITEM                                                       ');
    vSql.Add('create index idx_nfci_empresa_produto                             ');
    vSql.Add('on tb_nota_fiscal_consumidor_item (nfci_empresa, nfci_produto);   ');
    vSql.Add('                                                                  ');
    vSql.Add('-- NFC                                                            ');
    vSql.Add('create index idx_nfc_empresa_data                                 ');
    vSql.Add('on tb_nota_fiscal_consumidor (nfc_empresa, nfc_dt_venda);         ');
    UClassControleVersao.InserirScript(actVersao1011.Caption, '1.0.1.1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actVersao1012Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;

    // Passo 1: Adicionar a nova coluna
    vSql.Add(' DROP TABLE TB_GRADE_RADIO_MONTAGEM_ITEM;                                                      ');
    vSql.Add(' /******************************************************************************/              ');
    vSql.Add(' /****              Creating tables (without computed fields)               ****/              ');
    vSql.Add(' /******************************************************************************/              ');
    vSql.Add('   CREATE TABLE TB_GRADE_RADIO_MONTAGEM (                                                      ');
    vSql.Add('       GRM_EMPRESA INTEGER NOT NULL,                                                           ');
    vSql.Add('       GRM_ID INTEGER NOT NULL,                                                                ');
    vSql.Add('       GRM_ID_PROGRAMA INTEGER,                                                                ');
    vSql.Add('       GRM_INTERVALO INTEGER,                                                                  ');
    vSql.Add('       GRM_DIAS INTEGER,                                                                       ');
    vSql.Add('       GRM_DT_MONTAGEM TIMESTAMP,                                                              ');
    vSql.Add('       GRM_USUARIO INTEGER,                                                                    ');
    vSql.Add('       GRM_CLIENTE INTEGER,                                                                    ');
    vSql.Add('       GRM_TIPO VARCHAR(10),                                                                   ');
    vSql.Add('       GRM_JINGLE INTEGER,                                                                     ');
    vSql.Add('       GRM_DATA_EXEC DATE,                                                                     ');
    vSql.Add('       GRM_HORA_EXEC TIME);                                                                    ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE TABLE TB_PESSOA (                                                                    ');
    vSql.Add('       PES_ID INTEGER NOT NULL,                                                                ');
    vSql.Add('       PES_TIPO_PESSOA VARCHAR(1),                                                             ');
    vSql.Add('       PES_RSOCIAL_NOME VARCHAR(100),                                                          ');
    vSql.Add('       PES_FANTASIA_APELIDO VARCHAR(100),                                                      ');
    vSql.Add('       PES_CNPJ_CPF VARCHAR(14),                                                               ');
    vSql.Add('       PES_IE_RG VARCHAR(18),                                                                  ');
    vSql.Add('       PES_INSC_MUNICIPAL VARCHAR(20),                                                         ');
    vSql.Add('       PES_END INTEGER,                                                                        ');
    vSql.Add('       PES_ENDERECO VARCHAR(100),                                                              ');
    vSql.Add('       PES_COMPLEMENTO VARCHAR(20),                                                            ');
    vSql.Add('       PES_REFERENCIA VARCHAR(100),                                                            ');
    vSql.Add('       PES_NUMERO VARCHAR(10),                                                                 ');
    vSql.Add('       PES_BAIRRO VARCHAR(50),                                                                 ');
    vSql.Add('       PES_CIDADE INTEGER,                                                                     ');
    vSql.Add('       PES_CEP VARCHAR(10),                                                                    ');
    vSql.Add('       PES_TELEFONE VARCHAR(20),                                                               ');
    vSql.Add('       PES_FAX VARCHAR(20),                                                                    ');
    vSql.Add('       PES_CELULAR VARCHAR(20),                                                                ');
    vSql.Add('       PES_EMAIL VARCHAR(1000),                                                                ');
    vSql.Add('       PES_CONTATO VARCHAR(50),                                                                ');
    vSql.Add('       PES_OBSERVACAO VARCHAR(2000),                                                           ');
    vSql.Add('       PES_DT_CADASTRO DATE,                                                                   ');
    vSql.Add('       PES_DT_NASCIMENTO DATE,                                                                 ');
    vSql.Add('       PES_STATUS VARCHAR(1),                                                                  ');
    vSql.Add('       PES_CLIENTE VARCHAR(1),                                                                 ');
    vSql.Add('       PES_FORNECEDOR VARCHAR(1),                                                              ');
    vSql.Add('       PES_VENDEDOR VARCHAR(1),                                                                ');
    vSql.Add('       PES_COLABORADOR VARCHAR(1),                                                             ');
    vSql.Add('       PES_TRANSPORTADOR VARCHAR(1),                                                           ');
    vSql.Add('       PES_TECNICO VARCHAR(1),                                                                 ');
    vSql.Add('       PES_CONTA_RECEBER INTEGER,                                                              ');
    vSql.Add('       PES_CONTA_PAGAR INTEGER,                                                                ');
    vSql.Add('       PES_CONTA_CHEQUES_REC INTEGER,                                                          ');
    vSql.Add('       PES_CONTA_CREDITO_REC INTEGER,                                                          ');
    vSql.Add('       PES_CONTA_CREDITO_PAG INTEGER,                                                          ');
    vSql.Add('       PES_SELECIONADO VARCHAR(1),                                                             ');
    vSql.Add('       PES_FOTO BLOB,                                                                          ');
    vSql.Add('       PES_CODIGO_INTERNO VARCHAR(10),                                                         ');
    vSql.Add('       PES_DIGITAL1 BLOB,                                                                      ');
    vSql.Add('       PES_DIGITAL2 BLOB,                                                                      ');
    vSql.Add('       PES_DIGITAL3 BLOB,                                                                      ');
    vSql.Add('       PES_DATA_INICIO DATE,                                                                   ');
    vSql.Add('       PES_HORA_INICIO TIME,                                                                   ');
    vSql.Add('       PES_DATA_FIM DATE,                                                                      ');
    vSql.Add('       PES_HORA_FIM TIME,                                                                      ');
    vSql.Add('       PES_STATUS_ACESSO VARCHAR(1),                                                           ');
    vSql.Add('       PES_QUANTIDADE_ACESSO INTEGER,                                                          ');
    vSql.Add('       PES_DEPENDENTE VARCHAR(1),                                                              ');
    vSql.Add('       PES_DATA_CANCELAMENTO DATE,                                                             ');
    vSql.Add('       PES_MOTIVO VARCHAR(100),                                                                ');
    vSql.Add('       PES_SEXO VARCHAR(1),                                                                    ');
    vSql.Add('       PES_PROFISSAO VARCHAR(50),                                                              ');
    vSql.Add('       PES_COMPRADOR VARCHAR(1),                                                               ');
    vSql.Add('       PES_CONTA_DESPESAS INTEGER,                                                             ');
    vSql.Add('       PES_CONTA_RECEITAS INTEGER,                                                             ');
    vSql.Add('       PES_DOC_EXTERIOR VARCHAR(20),                                                           ');
    vSql.Add('       PES_EXTERIOR VARCHAR(1),                                                                ');
    vSql.Add('       PES_CODIGO_ACESSO VARCHAR(30),                                                          ');
    vSql.Add('       PES_CONTRIBUINTE VARCHAR(1),                                                            ');
    vSql.Add('       PES_INTERMEDIADOR VARCHAR(1),                                                           ');
    vSql.Add('       PES_ADM_CARTAO VARCHAR(1),                                                              ');
    vSql.Add('       PES_INSC_SUFRAMA VARCHAR(10),                                                           ');
    vSql.Add('       PES_ULTIMA_ALTERACAO TIMESTAMP DEFAULT current_timestamp,                               ');
    vSql.Add('       PES_GUID VARCHAR(50),                                                                   ');
    vSql.Add('       PES_ATT_SERVIDOR VARCHAR(1),                                                            ');
    vSql.Add('       PES_ID_IFOOD VARCHAR(100),                                                              ');
    vSql.Add('       PES_ID_SERVIDOR INTEGER,                                                                ');
    vSql.Add('       PES_ID_LOCAL INTEGER,                                                                   ');
    vSql.Add('       PES_ESTACAO_PDV INTEGER,                                                                ');
    vSql.Add('       PES_ID_MELI VARCHAR(100));                                                              ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE TABLE TB_PESSOA_ANALISE (                                                            ');
    vSql.Add('       PAN_PESSOA INTEGER NOT NULL,                                                            ');
    vSql.Add('       PAN_SPC VARCHAR(1),                                                                     ');
    vSql.Add('       PAN_RENDA NUMERIC(15,2),                                                                ');
    vSql.Add('       PAN_COMPROVANTE VARCHAR(1),                                                             ');
    vSql.Add('       PAN_NATURALIDADE VARCHAR(100),                                                          ');
    vSql.Add('       PAN_PAI VARCHAR(100),                                                                   ');
    vSql.Add('       PAN_MAE VARCHAR(100),                                                                   ');
    vSql.Add('       PAN_OBSERVACAO VARCHAR(2000),                                                           ');
    vSql.Add('       PAN_ESTADO_CIVIL VARCHAR(30),                                                           ');
    vSql.Add('       PAN_CONJUGE VARCHAR(100),                                                               ');
    vSql.Add('       PAN_TEMPO_EMPREGADO VARCHAR(20),                                                        ');
    vSql.Add('       PAN_EMPRESA_TRAB VARCHAR(100),                                                          ');
    vSql.Add('       PAN_CARGO VARCHAR(50),                                                                  ');
    vSql.Add('       PAN_REFERENCIA VARCHAR(100),                                                            ');
    vSql.Add('       PAN_CONF_REF VARCHAR(100),                                                              ');
    vSql.Add('       PAN_REF_2 VARCHAR(100),                                                                 ');
    vSql.Add('       PAN_CONF_REF_2 VARCHAR(100),                                                            ');
    vSql.Add('       PAN_REF_3 VARCHAR(100),                                                                 ');
    vSql.Add('       PAN_CONF_REF_3 VARCHAR(100),                                                            ');
    vSql.Add('       PAN_CASA VARCHAR(1),                                                                    ');
    vSql.Add('       PAN_COMPROVANTE_END VARCHAR(1));                                                        ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE TABLE TB_PESSOA_CONF (                                                               ');
    vSql.Add('       PEC_ID INTEGER NOT NULL,                                                                ');
    vSql.Add('       PEC_LIMITE_CREDITO NUMERIC(15,2),                                                       ');
    vSql.Add('       PEC_AJUSTE NUMERIC(15,2),                                                               ');
    vSql.Add('       PEC_REGIME VARCHAR(1),                                                                  ');
    vSql.Add('       PEC_AJUSTAR VARCHAR(1),                                                                 ');
    vSql.Add('       PEC_TIPO_PESSOA VARCHAR(1),                                                             ');
    vSql.Add('       PEC_ALTERAR_FORMA_PAGTO VARCHAR(1),                                                     ');
    vSql.Add('       PEC_PERMITE_DESCONTO VARCHAR(1),                                                        ');
    vSql.Add('       PEC_TRIBUTA_IPI VARCHAR(1),                                                             ');
    vSql.Add('       PEC_TRIBUTA_ICMS VARCHAR(1),                                                            ');
    vSql.Add('       PEC_EXPORTAR_MOBILE VARCHAR(1),                                                         ');
    vSql.Add('       PEC_CIDADE INTEGER);                                                                    ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE TABLE TB_PESSOA_DEPENDENTE (                                                         ');
    vSql.Add('       PED_PESSOA INTEGER NOT NULL,                                                            ');
    vSql.Add('       PED_SEQUENCIAL INTEGER NOT NULL,                                                        ');
    vSql.Add('       PED_DEPENDENTE INTEGER,                                                                 ');
    vSql.Add('       PED_PARENTESCO INTEGER);                                                                ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE TABLE TB_PESSOA_FOTOS (                                                              ');
    vSql.Add('       PEF_ID INTEGER NOT NULL,                                                                ');
    vSql.Add('       PEF_PESSOA INTEGER NOT NULL,                                                            ');
    vSql.Add('       PEF_SEQUENCIA INTEGER NOT NULL,                                                         ');
    vSql.Add('       PEF_DESCRICAO VARCHAR(100),                                                             ');
    vSql.Add('       PEF_FOTO BLOB,                                                                          ');
    vSql.Add('       PEF_ORDEM_PDV INTEGER,                                                                  ');
    vSql.Add('       PEF_EXIBIR_PDV VARCHAR(1),                                                              ');
    vSql.Add('       PEF_TODOS_PDV VARCHAR(1),                                                               ');
    vSql.Add('       PEF_DOC_FRENTE VARCHAR(1),                                                              ');
    vSql.Add('       PEF_DOC_VERSO VARCHAR(1));                                                              ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE TABLE TB_PROD_VARIACAO_ATRIBUTO (                                                    ');
    vSql.Add('       PVA_ID INTEGER NOT NULL,                                                                ');
    vSql.Add('       PVA_PRODUTO INTEGER NOT NULL,                                                           ');
    vSql.Add('       PVA_VARIACAO INTEGER NOT NULL,                                                          ');
    vSql.Add('       PVA_TIPO_ATRIBUTO INTEGER,                                                              ');
    vSql.Add('       PVA_ATRIBUTO INTEGER);                                                                  ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE TABLE TB_PRODUTO_VARIACAO (                                                          ');
    vSql.Add('       PRV_PRODUTO INTEGER NOT NULL,                                                           ');
    vSql.Add('       PRV_ID INTEGER NOT NULL,                                                                ');
    vSql.Add('       PRV_DESCRICAO VARCHAR(100),                                                             ');
    vSql.Add('       PRV_PRECO NUMERIC(15,6),                                                                ');
    vSql.Add('       PRV_NCM VARCHAR(10),                                                                    ');
    vSql.Add('       PRV_MONTAR_DESCRICAO VARCHAR(1),                                                        ');
    vSql.Add('       PRV_COD_BARRAS VARCHAR(20),                                                             ');
    vSql.Add('       PRV_STATUS VARCHAR(1),                                                                  ');
    vSql.Add('       PRV_IMAGEM BLOB,                                                                        ');
    vSql.Add('       PRV_REFERENCIA VARCHAR(30),                                                             ');
    vSql.Add('       PRV_DESCRICAO_MELI VARCHAR(100),                                                        ');
    vSql.Add('       PRV_MOSTRAR_BARRAS_NFE VARCHAR(1));                                                     ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE TABLE TB_TIPO_VARIACAO (                                                             ');
    vSql.Add('       TVR_ID INTEGER NOT NULL,                                                                ');
    vSql.Add('       TVR_DESCRICAO VARCHAR(100),                                                             ');
    vSql.Add('       TVR_ID_MELI VARCHAR(50));                                                               ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE TABLE TB_VARIACAO_ATRIBUTO (                                                         ');
    vSql.Add('       VAR_ID INTEGER NOT NULL,                                                                ');
    vSql.Add('       VAR_TIPO_VARIACAO INTEGER,                                                              ');
    vSql.Add('       VAR_TIPO_ATRIBUTO INTEGER,                                                              ');
    vSql.Add('       VAR_ORDEM_DESCRICAO INTEGER);                                                           ');
    vSql.Add('                                                                                               ');
    vSql.Add('                                                                                               ');
    vSql.Add('   /******************************************************************************/            ');
    vSql.Add('   /****                           Altering tables                            ****/            ');
    vSql.Add('   /******************************************************************************/            ');
    vSql.Add('   ALTER TABLE TB_UNIDADE_MEDIDA                                                               ');
    vSql.Add('     ADD UN_PESAVEL VARCHAR(1);                                                                ');
    vSql.Add('                                                                                               ');
    vSql.Add('                                                                                               ');
    vSql.Add('   /******************************************************************************/            ');
    vSql.Add('   /****                           Creating indices                           ****/            ');
    vSql.Add('   /******************************************************************************/            ');
    vSql.Add('   CREATE INDEX TB_PESSOA_DEPENDENTE_IDX_DEP                                                   ');
    vSql.Add('     ON TB_PESSOA_DEPENDENTE (PED_DEPENDENTE);                                                 ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE INDEX TB_PESSOA_IDXCIDADE                                                            ');
    vSql.Add('     ON TB_PESSOA (PES_CIDADE);                                                                ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE INDEX TB_PESSOA_IDXCLI                                                               ');
    vSql.Add('     ON TB_PESSOA (PES_CLIENTE);                                                               ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE INDEX TB_PESSOA_IDXCOMP                                                              ');
    vSql.Add('     ON TB_PESSOA (PES_COMPRADOR);                                                             ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE INDEX TB_PESSOA_IDXFOR                                                               ');
    vSql.Add('     ON TB_PESSOA (PES_FORNECEDOR);                                                            ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE INDEX TB_PESSOA_IDXGUID                                                              ');
    vSql.Add('     ON TB_PESSOA (PES_GUID);                                                                  ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE INDEX TB_PESSOA_IDXTEC                                                               ');
    vSql.Add('     ON TB_PESSOA (PES_TECNICO);                                                               ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE INDEX TB_PESSOA_IDXTRANSP                                                            ');
    vSql.Add('     ON TB_PESSOA (PES_TRANSPORTADOR);                                                         ');
    vSql.Add('                                                                                               ');
    vSql.Add('   CREATE INDEX TB_PESSOA_IDXVDR                                                               ');
    vSql.Add('     ON TB_PESSOA (PES_VENDEDOR);                                                              ');
    vSql.Add('                                                                                               ');
    vSql.Add('                                                                                               ');
    vSql.Add('   /******************************************************************************/            ');
    vSql.Add('   /****                   Creating primary key constraints                   ****/            ');
    vSql.Add('   /******************************************************************************/            ');
    vSql.Add('   RECONNECT;                                                                                  ');
    vSql.Add('                                                                                               ');
    vSql.Add('   ALTER TABLE TB_GRADE_RADIO_MONTAGEM ADD CONSTRAINT PK_TB_GRADE_RADIO_MONTAGEM PRIMARY KEY (GRM_EMPRESA, GRM_ID);  ');
    vSql.Add('                                                                                                                     ');
    vSql.Add('   ALTER TABLE TB_PESSOA ADD CONSTRAINT PK_TB_PESSOA_1 PRIMARY KEY (PES_ID);                                         ');
    vSql.Add('                                                                                                                     ');
    vSql.Add('   ALTER TABLE TB_PESSOA_ANALISE ADD CONSTRAINT PK_TB_PESSOA_ANALISE_1 PRIMARY KEY (PAN_PESSOA);                     ');
    vSql.Add('                                                                                                                     ');
    vSql.Add('   ALTER TABLE TB_PESSOA_CONF ADD CONSTRAINT PK_TB_PESSOA_CONF_1 PRIMARY KEY (PEC_ID);                               ');
    vSql.Add('                                                                                                                     ');
    vSql.Add('   ALTER TABLE TB_PESSOA_DEPENDENTE ADD CONSTRAINT PK_TB_PESSOA_DEPENDENTE_1 PRIMARY KEY (PED_PESSOA, PED_SEQUENCIAL);  ');
    vSql.Add('                                                                                                                        ');
    vSql.Add('   ALTER TABLE TB_PESSOA_FOTOS ADD CONSTRAINT PK_TB_PESSOA_FOTOS_1 PRIMARY KEY (PEF_ID);                                ');
    vSql.Add('                                                                                                                        ');
    vSql.Add('   ALTER TABLE TB_PROD_VARIACAO_ATRIBUTO ADD CONSTRAINT PK_TB_PROD_VARIACAO_ATRIBUTO_1 PRIMARY KEY (PVA_ID);            ');
    vSql.Add('                                                                                                                        ');
    vSql.Add('   ALTER TABLE TB_PRODUTO_VARIACAO ADD CONSTRAINT PK_TB_PRODUTO_VARIACAO_1 PRIMARY KEY (PRV_ID);                        ');
    vSql.Add('                                                                                                                        ');
    vSql.Add('   ALTER TABLE TB_TIPO_VARIACAO ADD CONSTRAINT PK_TB_TIPO_VARIACAO_1 PRIMARY KEY (TVR_ID);                              ');
    vSql.Add('                                                                                                                        ');
    vSql.Add('   ALTER TABLE TB_VARIACAO_ATRIBUTO ADD CONSTRAINT PK_TB_VARIACAO_ATRIBUTO_1 PRIMARY KEY (VAR_ID);                      ');
    vSql.Add('                                                                                                                        ');
    vSql.Add('                                                                                                                        ');
    vSql.Add('   /******************************************************************************/                                     ');
    vSql.Add('   /****                   Creating foreign key constraints                   ****/                                     ');
    vSql.Add('   /******************************************************************************/                                     ');
    vSql.Add('   RECONNECT;                                                                                                           ');
    vSql.Add('                                                                                                                        ');
    vSql.Add('   ALTER TABLE TB_PESSOA_FOTOS ADD CONSTRAINT FK_TB_PESSOA_FOTOS_PES FOREIGN KEY (PEF_PESSOA) REFERENCES TB_PESSOA (PES_ID);  ');
    vSql.Add('                                                                                                                              ');
    vSql.Add('   ALTER TABLE TB_PROD_VARIACAO_ATRIBUTO ADD CONSTRAINT FK_TB_PROD_VARIACAO FOREIGN KEY (PVA_VARIACAO) REFERENCES TB_PRODUTO_VARIACAO (PRV_ID);  ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('   /******************************************************************************/                                                              ');
    vSql.Add('   /****                     Granting missing privileges                      ****/                                                              ');
    vSql.Add('   /******************************************************************************/                                                              ');
    vSql.Add('   GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_GRADE_RADIO_MONTAGEM TO SYSDBA WITH GRANT OPTION;                                      ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('   GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_PESSOA TO SYSDBA WITH GRANT OPTION;                                                    ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('   GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_PESSOA_DEPENDENTE TO SYSDBA WITH GRANT OPTION;                                         ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('   GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_PESSOA_ANALISE TO SYSDBA WITH GRANT OPTION;                                            ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('   GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_PESSOA_CONF TO SYSDBA WITH GRANT OPTION;                                               ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('   GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_PESSOA_FOTOS TO SYSDBA WITH GRANT OPTION;                                              ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('   GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_PRODUTO_VARIACAO TO SYSDBA WITH GRANT OPTION;                                          ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('   GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_PROD_VARIACAO_ATRIBUTO TO SYSDBA WITH GRANT OPTION;                                    ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('   GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_TIPO_VARIACAO TO SYSDBA WITH GRANT OPTION;                                             ');
    vSql.Add('                                                                                                                                                 ');
    vSql.Add('   GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON TB_VARIACAO_ATRIBUTO TO SYSDBA WITH GRANT OPTION;                                         ');

    UClassControleVersao.InserirScript(actVersao1012.Caption, '1.0.1.2', vSql);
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
