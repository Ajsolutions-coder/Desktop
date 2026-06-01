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
    actScript1: TAction;
    actScript2: TAction;
    procedure fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
      const AMessage: string; AKind: TFDScriptOutputKind);
    procedure actScript1Execute(Sender: TObject);
    procedure FDGUIxScriptDialog1Hide(Sender: TObject);
    procedure actScript2Execute(Sender: TObject);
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

procedure TDMControleVersao.actScript1Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
//    vSql.Clear;
//    vSql.Add(' /* Create Table... */                                             ');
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

//    vSql.Clear;
//    vSql.Add(' /* Create Table... */                                                                       ');
//    vSql.Add(' CREATE TABLE TB_CONTROLE_VERSAO(CTR_ID INTEGER NOT NULL,                                    ');
//    vSql.Add(' CTR_ACAO VARCHAR(20) CHARACTER SET NONE NOT NULL,                                           ');
//    vSql.Add(' CTR_STATUS VARCHAR(1) CHARACTER SET NONE,                                                   ');
//    vSql.Add(' CTR_VERSAO VARCHAR(10) CHARACTER SET NONE,                                                  ');
//    vSql.Add(' CTR_SCRIPT BLOB,                                                                            ');
//    vSql.Add(' CTR_LOG BLOB,                                                                               ');
//    vSql.Add(' CTR_ERROS BLOB,                                                                             ');
//    vSql.Add(' CTR_DT_LANCAMENTO TIMESTAMP,                                                                ');
//    vSql.Add(' CTR_DT_ATUALIZACAO TIMESTAMP);                                                              ');
//    vSql.Add('                                                                                             ');
//    vSql.Add(' DESCRIBE FIELD CTR_STATUS TABLE TB_CONTROLE_VERSAO                                          ');
//    vSql.Add(' ''P - PENDENTE                                                                              ');
//    vSql.Add(' A - ATUALIZADO                                                                              ');
//    vSql.Add(' E - ERROS'';                                                                                ');
//    vSql.Add('                                                                                             ');
//    vSql.Add(' /* Create Primary Key... */                                                                 ');
//    vSql.Add(' ALTER TABLE TB_CONTROLE_VERSAO ADD CONSTRAINT PK_TB_CONTROLE_VERSAO_1 PRIMARY KEY (CTR_ID); ');
//    vSql.Add('                                                                                             ');
//    vSql.Add(' /* Create(Add) privilege */                                                                 ');
//    vSql.Add(' GRANT ALL ON TB_CONTROLE_VERSAO TO SYSDBA WITH GRANT OPTION;                                ');

      UClassControleVersao.InserirScript(actScript1.Caption, '1.0.0.1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.actScript2Execute(Sender: TObject);
var
  vSql: TStringList;
  vArqScript: string;
begin
  vSql := TStringList.Create;
  try
    vSql.Clear;
    vSql.Add(' ALTER TABLE TB_CONFIGURACAO     ');
    vSql.Add('     ADD CON_DLL VARCHAR(5000);  ');

      UClassControleVersao.InserirScript(actScript2.Caption, '1.0.0.2', vSql);
  finally
    FreeAndNil(vSql);
  end;

end;

procedure TDMControleVersao.FDGUIxScriptDialog1Hide(Sender: TObject);
begin
  //MessageDlg('Fim da Atualização!', mtInformation, [mbOk], 0);
end;

procedure TDMControleVersao.fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
  const AMessage: string; AKind: TFDScriptOutputKind);
begin
//  FrmControleVersao.mmoSpoolPut.Lines.Add(AMessage);
//  FrmControleVersao.mmoLog.Lines.Add(AMessage);
end;

end.
