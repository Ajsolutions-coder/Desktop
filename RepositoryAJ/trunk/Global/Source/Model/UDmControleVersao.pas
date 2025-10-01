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
