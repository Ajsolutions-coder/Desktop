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
    procedure fdscrptATUALIZARSpoolPut(AEngine: TFDScript;
      const AMessage: string; AKind: TFDScriptOutputKind);
    procedure FDGUIxScriptDialog1Hide(Sender: TObject);
    procedure actVersao1010Execute(Sender: TObject);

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
