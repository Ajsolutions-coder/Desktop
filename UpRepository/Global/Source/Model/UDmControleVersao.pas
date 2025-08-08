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
    procedure fdscrptATUALIZARGetText(AEngine: TFDScript;
      const AFileName: string; AMode: TFDScriptTextMode;
      out AText: TFDTextFile);
    procedure fdscrptATUALIZARConsoleGet(AEngine: TFDScript;
      const APrompt: string; var AResult: string);
    procedure fdscrptATUALIZARHostCommand(AEngine: TFDScript;
      const ACommand: string; var ADoDefault: Boolean);
    procedure fdscrptATUALIZARError(ASender, AInitiator: TObject;
      var AException: Exception);
    procedure fdscrptATUALIZARConsolePut(AEngine: TFDScript;
      const AMessage: string; AKind: TFDScriptOutputKind);
    procedure fdscrptATUALIZARReleaseText(AEngine: TFDScript;
      const AFileName: string; AMode: TFDScriptTextMode;
      out AText: TFDTextFile);
    procedure fdscrptATUALIZARConsoleLockUpdate(AEngine: TFDScript;
      ALock: Boolean);
    procedure fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
      const AMessage: string; AKind: TFDScriptOutputKind);
    procedure actScript1Execute(Sender: TObject);
    procedure FDGUIxScriptDialog1Hide(Sender: TObject);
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
    vSql.Clear;
    vSql.Add(' /* Create Table... */                                             ');
    vSql.Add(' CREATE TABLE TB_TESTE_ATT(TESTE_ID INTEGER,                       ');
    vSql.Add(' TESTE_VARCHAR VARCHAR(10));                                       ');


    vSql.Add(' COMMENT ON COLUMN TB_CONTROLE_VERSAO.CTR_STATUS IS                ');
    vSql.Add(' ''P - PENDENTE                                                    ');
    vSql.Add(' A - ATUALIZADO                                                    ');
    vSql.Add(' E - ERROS'';                                                      ');

    vSql.Add(' /* WARNING:                                                       ');
    vSql.Add(' Cannot perform safe conversion of TB_PRODUTO_GRADE.PRDG_REFERENCIA datatype from VARCHAR(20) to INTEGER */ ');
    vSql.Add(' update RDB$FIELDS set                                             ');
    vSql.Add(' RDB$FIELD_TYPE = 8,                                               ');
    vSql.Add(' RDB$FIELD_LENGTH = 4,                                             ');
    vSql.Add(' RDB$CHARACTER_LENGTH = NULL,                                      ');
    vSql.Add(' RDB$CHARACTER_SET_ID = NULL                                       ');
    vSql.Add(' where RDB$FIELD_NAME = ''RDB$1752'';                                ');

    vSql.Add(' update RDB$RELATION_FIELDS set                                    ');
    vSql.Add(' RDB$COLLATION_ID = -1                                             ');
    vSql.Add(' where (RDB$FIELD_NAME = ''PRDG_REFERENCIA'') and                    ');
    vSql.Add(' (RDB$RELATION_NAME = ''TB_PRODUTO_GRADE'');                         ');

    UClassControleVersao.InserirScript(actScript1.Caption, '1.0.0.1', vSql);
  finally
    FreeAndNil(vSql);
  end;
end;

procedure TDMControleVersao.FDGUIxScriptDialog1Hide(Sender: TObject);
begin
  MessageDlg('Fim da Atualização!', mtInformation, [mbOk], 0);
end;

procedure TDMControleVersao.fdscrptATUALIZARConsoleGet(AEngine: TFDScript;
  const APrompt: string; var AResult: string);
begin
  FrmControleVersao.mmoConsoleGet.Lines.Add(AResult);
  FrmControleVersao.mmoLog.Lines.Add(AResult);
end;

procedure TDMControleVersao.fdscrptATUALIZARConsoleLockUpdate(
  AEngine: TFDScript; ALock: Boolean);
begin
  FrmControleVersao.mmoConsoleLockUpdate.Lines.Add(AEngine.ToString);
  FrmControleVersao.mmoLog.Lines.Add(AEngine.ToString);
end;

procedure TDMControleVersao.fdscrptATUALIZARConsolePut(AEngine: TFDScript;
  const AMessage: string; AKind: TFDScriptOutputKind);
begin
  FrmControleVersao.mmoConsolePut.Lines.Add(AMessage);
  FrmControleVersao.mmoLog.Lines.Add(AMessage);
  vLog.Add(AMessage)
end;

procedure TDMControleVersao.fdscrptATUALIZARError(ASender, AInitiator: TObject;
  var AException: Exception);
begin
  FrmControleVersao.mmoError.Lines.Add(AException.Message);
  FrmControleVersao.mmoLog.Lines.Add(AException.Message);
  vErro.Add(AException.Message);
end;

procedure TDMControleVersao.fdscrptATUALIZARGetText(AEngine: TFDScript;
  const AFileName: string; AMode: TFDScriptTextMode; out AText: TFDTextFile);
begin
  if Atext <> nil then
  begin
    FrmControleVersao.mmoGetText.Lines.Add(AText.ReadLine);
    FrmControleVersao.mmoLog.Lines.Add(AText.ReadLine);
  end;
end;

procedure TDMControleVersao.fdscrptATUALIZARHostCommand(AEngine: TFDScript;
  const ACommand: string; var ADoDefault: Boolean);
begin
  FrmControleVersao.mmoHostCommand.Lines.Add(ACommand);
  FrmControleVersao.mmoLog.Lines.Add(ACommand);
end;

procedure TDMControleVersao.fdscrptATUALIZARReleaseText(AEngine: TFDScript;
  const AFileName: string; AMode: TFDScriptTextMode; out AText: TFDTextFile);
begin
  if Atext <> nil then
  begin
    FrmControleVersao.mmoRealeaseText.Lines.Add(AText.ReadLine);
    FrmControleVersao.mmoLog.Lines.Add(AText.ReadLine);
  end;
end;

procedure TDMControleVersao.fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
  const AMessage: string; AKind: TFDScriptOutputKind);
begin
//  FrmControleVersao.mmoSpoolPut.Lines.Add(AMessage);
//  FrmControleVersao.mmoLog.Lines.Add(AMessage);

end;

end.
