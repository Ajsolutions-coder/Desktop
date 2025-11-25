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
    fdqryLISTA_CONTROLE_VERSAOCTR_ID: TIntegerField;
    fdqryLISTA_CONTROLE_VERSAOCTR_VERSAO: TStringField;
    fdqryLISTA_CONTROLE_VERSAOCTR_STATUS: TStringField;
    fdqryLISTA_CONTROLE_VERSAOCTR_SCRIPT: TBlobField;
    fdqryLISTA_CONTROLE_VERSAOCTR_DT_ATUALIZACAO: TSQLTimeStampField;
    fdqryLISTA_CONTROLE_VERSAOCTR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CONTROLE_VERSAOCTR_ACAO: TStringField;
    fdqryLISTA_CONTROLE_VERSAOCTR_LOG: TBlobField;
    fdqryLISTA_CONTROLE_VERSAOCTR_ERROS: TBlobField;
    fdtrnsControleVersao: TFDTransaction;
    dsLISTA_CONTROLE_VERSAO: TDataSource;
    fdscrptATUALIZAR: TFDScript;
    actlstScripts: TActionList;
    FDGUIxScriptDialog1: TFDGUIxScriptDialog;
    dsConexoes: TDataSource;
    Conexoes: TFDQuery;
    fdqryConexoesMONATTACHMENT_ID: TIntegerField;
    fdqryConexoesMONSERVER_PID: TIntegerField;
    fdqryConexoesMONSTATE: TSmallintField;
    fdqryConexoesMONATTACHMENT_NAME: TStringField;
    fdqryConexoesMONUSER: TStringField;
    fdqryConexoesMONROLE: TStringField;
    fdqryConexoesMONREMOTE_PROTOCOL: TStringField;
    fdqryConexoesMONREMOTE_ADDRESS: TStringField;
    fdqryConexoesMONREMOTE_PID: TIntegerField;
    fdqryConexoesMONCHARACTER_SET_ID: TSmallintField;
    fdqryConexoesMONTIMESTAMP: TSQLTimeStampField;
    fdqryConexoesMONGARBAGE_COLLECTION: TSmallintField;
    fdqryConexoesMONREMOTE_PROCESS: TStringField;
    fdqryConexoesMONSTAT_ID: TIntegerField;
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
    actVersao1: TAction;
    actVersao2: TAction;
    actVersao3: TAction;
    actVersao4: TAction;
    actVersao5: TAction;
    actVersao6: TAction;
    procedure fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
      const AMessage: string; AKind: TFDScriptOutputKind);
    procedure actversao1Execute(Sender: TObject);
    procedure FDGUIxScriptDialog1Hide(Sender: TObject);
    procedure actVersao2Execute(Sender: TObject);
    procedure actVersao3Execute(Sender: TObject);
    procedure actVersao4Execute(Sender: TObject);
    procedure actVersao5Execute(Sender: TObject);
    procedure actVersao6Execute(Sender: TObject);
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

procedure TDMControleVersao.actversao1Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' /* Create Table... */                                             ');
//    vSql.Add(' CREATE TABLE TB_TESTE_ATT(TESTE_ID INTEGER,                       ');
//    vSql.Add(' TESTE_VARCHAR VARCHAR(10));                                       ');
//
//
//    vSql.Add(' COMMENT ON COLUMN TB_CONTROLE_VERSAO.CTR_STATUS IS                ');
//    vSql.Add(' ''P - PENDENTE                                                    ');
//    vSql.Add(' A - ATUALIZADO                                                    ');
//    vSql.Add(' E - ERROS'';                                                      ');
//
//    vSql.Add(' /* WARNING:                                                       ');
//    vSql.Add(' Cannot perform safe conversion of TB_PRODUTO_GRADE.PRDG_REFERENCIA datatype from VARCHAR(20) to INTEGER */ ');
//    vSql.Add(' update RDB$FIELDS set                                             ');
//    vSql.Add(' RDB$FIELD_TYPE = 8,                                               ');
//    vSql.Add(' RDB$FIELD_LENGTH = 4,                                             ');
//    vSql.Add(' RDB$CHARACTER_LENGTH = NULL,                                      ');
//    vSql.Add(' RDB$CHARACTER_SET_ID = NULL                                       ');
//    vSql.Add(' where RDB$FIELD_NAME = ''RDB$1752'';                                ');
//
//    vSql.Add(' update RDB$RELATION_FIELDS set                                    ');
//    vSql.Add(' RDB$COLLATION_ID = -1                                             ');
//    vSql.Add(' where (RDB$FIELD_NAME = ''PRDG_REFERENCIA'') and                    ');
//    vSql.Add(' (RDB$RELATION_NAME = ''TB_PRODUTO_GRADE'');                         ');
//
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
    vSql.Add(' ALTER TABLE TB_RECEBIMENTO                       ');
    vSql.Add('   DROP CONSTRAINT FK_TB_RECEBIMENTO_CLIENTE;     ');
    vSql.Add(' ALTER TABLE TB_RECEBIMENTO                       ');
    vSql.Add('   ADD REC_PARCELA INTEGER,                       ');
    vSql.Add('   ADD REC_QTDE_PARCELA INTEGER;                  ');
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
    vSql.Add(' ALTER TABLE TB_BORDERO_COBRANCA_ITEM             ');
    vSql.Add('   DROP CONSTRAINT FK_TB_BORDERO_COBRANCA;        ');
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
    vSql.Add(' ALTER TABLE TB_BORDERO_COBRANCA          ');
    vSql.Add('     ADD BDC_FORMA_PGTO INTEGER;          ');
    vSql.Add(' ALTER TABLE TB_BORDERO_COBRANCA_CLIENTE  ');
    vSql.Add('    ADD BCC_FORMA_PGTO INTEGER;           ');
    vSql.Add(' ALTER TABLE TB_BORDERO_COBRANCA_ITEM     ');
    vSql.Add('    ADD BCI_FORMA_PGTO INTEGER;           ');
    vSql.Add(' ALTER TABLE TB_BORDERO_COBRANCA_ITEM     ');
    vSql.Add('    ADD BCI_DATA_REFERENCIA DATE;         ');
    vSql.Add(' ALTER TABLE TB_BORDERO_COBRANCA_ITEM     ');
    vSql.Add('    ADD BCI_COBRANCA_ORIGEM INTEGER;      ');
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
    vSql.Add(' ALTER TABLE TB_CLIENTE                   ');
    vSql.Add('     ADD CLI_BLOQUEADO2 VARCHAR(1);       ');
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
    vSql.Add(' ALTER TABLE TB_CLIENTE                   ');
    vSql.Add('     ADD CLI_FIM_CONTRATO VARCHAR(1);     ');
    UClassControleVersao.InserirScript(actVersao6.Caption, '1.0.0.6', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.FDGUIxScriptDialog1Hide(Sender: TObject);
begin
  MessageDlg('Fim da Atualização!', mtInformation, [mbOk], 0);
end;

procedure TDMControleVersao.fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
  const AMessage: string; AKind: TFDScriptOutputKind);
begin
//  FrmControleVersao.mmoSpoolPut.Lines.Add(AMessage);
//  FrmControleVersao.mmoLog.Lines.Add(AMessage);

end;

end.
