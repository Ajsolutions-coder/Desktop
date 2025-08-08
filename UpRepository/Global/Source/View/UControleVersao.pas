unit UControleVersao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, Vcl.Menus,
  Vcl.StdCtrls, cxButtons, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, cxContainer, FireDAC.UI.Intf, FireDAC.Stan.Async,
  FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util, FireDAC.Stan.Intf,
  FireDAC.Comp.Script, cxTextEdit, cxMemo, Vcl.ComCtrls, System.Actions,
  Vcl.ActnList, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxDBEdit, cxImageComboBox, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls;

type
  TFrmControleVersao = class(TForm)
    pgcControle: TPageControl;
    tsVersao: TTabSheet;
    pnlDados: TPanel;
    tsLog: TTabSheet;
    Panel1: TPanel;
    pnlControles: TPanel;
    btnAtualizar: TcxButton;
    btnSair: TcxButton;
    mmoLog: TcxMemo;
    tsConsoleLockUpdate: TTabSheet;
    tsError: TTabSheet;
    tsGetText: TTabSheet;
    tsHostCommand: TTabSheet;
    tsReleaseText: TTabSheet;
    tsSpoolPut: TTabSheet;
    Panel2: TPanel;
    mmoConsoleLockUpdate: TcxMemo;
    Panel3: TPanel;
    mmoError: TcxMemo;
    Panel4: TPanel;
    mmoGetText: TcxMemo;
    Panel5: TPanel;
    mmoHostCommand: TcxMemo;
    Panel6: TPanel;
    mmoRealeaseText: TcxMemo;
    Panel7: TPanel;
    mmoSpoolPut: TcxMemo;
    tsConsolePut: TTabSheet;
    Panel8: TPanel;
    mmoConsolePut: TcxMemo;
    tsScript: TTabSheet;
    grpVersões: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CTR_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTR_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTR_VERSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTR_ACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTR_DT_ATUALIZACAO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    tsConsoleGet: TTabSheet;
    Panel9: TPanel;
    mmoConsoleGet: TcxMemo;
    pnlMensagens: TPanel;
    grpProgresso: TGroupBox;
    dbmmoCTR_LOG: TcxDBMemo;
    grpErros: TGroupBox;
    dbmmoCTR_ERROS: TcxDBMemo;
    grpScript: TGroupBox;
    dbmmoCTR_SCRIPT: TcxDBMemo;
    actmgrLegenda: TActionManager;
    actAtualizado: TAction;
    actAtualizadoComErro: TAction;
    ActionToolBar1: TActionToolBar;
    actDesatualizado: TAction;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSairClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure actAtualizadoExecute(Sender: TObject);
    procedure actAtualizadoComErroExecute(Sender: TObject);
    procedure actDesatualizadoExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmControleVersao: TFrmControleVersao;

implementation

{$R *.dfm}

uses UDmControleVersao, UClassControleVersao, UDMBase;

procedure TFrmControleVersao.actAtualizadoComErroExecute(Sender: TObject);
begin
  //
end;

procedure TFrmControleVersao.actAtualizadoExecute(Sender: TObject);
begin
  //
end;

procedure TFrmControleVersao.actDesatualizadoExecute(Sender: TObject);
begin
  //
end;

procedure TFrmControleVersao.btnAtualizarClick(Sender: TObject);
begin
  DMBase.fdconBase.StartTransaction;
  try
    UClassControleVersao.ExecutarScript;
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Refresh;
  finally
    DMBase.fdconBase.Commit;
  end;

end;

procedure TFrmControleVersao.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmControleVersao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.State in [dsEdit, dsInsert]) then
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Post;

  if (DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Active) then
    DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Close;

  if (DMControleVersao.fdtrnsControleVersao.Active) then
    DMControleVersao.fdtrnsControleVersao.Commit;
end;

procedure TFrmControleVersao.FormShow(Sender: TObject);
begin
  DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Open();
end;

end.
