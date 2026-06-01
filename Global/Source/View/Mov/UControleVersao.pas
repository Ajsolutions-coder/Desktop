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
  Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxUIAClasses, dxSkinWXI;

type
  TFrmControleVersao = class(TForm)
    pgcControle: TPageControl;
    tsVersao: TTabSheet;
    pnlDados: TPanel;
    pnlControles: TPanel;
    btnAtualizar: TcxButton;
    btnSair: TcxButton;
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
    actDesatualizado: TAction;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    grpVersões: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1CTR_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CTR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CTR_VERSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CTR_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CTR_DT_ATUALIZACAO: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    actntlbr: TActionToolBar;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSairClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure actAtualizadoExecute(Sender: TObject);
    procedure actAtualizadoComErroExecute(Sender: TObject);
    procedure actDesatualizadoExecute(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmControleVersao: TFrmControleVersao;

implementation

{$R *.dfm}

uses UDmControleVersao, UClassControleVersao, UDMBase, UFrmConexoes; //, UFrmConexoes;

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
  DMControleVersao.Conexoes.close;
  DMControleVersao.Conexoes.open;

  if DMControleVersao.fdqryConexoesMONATTACHMENT_ID.value > 0 then
  begin
      MessageDlg('Existem Estações Conectadas na Base de dados!' + #13 +
                 'Para Atualizar feche o sistema em todas as estações. ', mtWarning, [mbOK], 0);
      FrmConexoes := TFrmConexoes.Create(FrmConexoes);
      try
         FrmConexoes.Tag := 1;

         FrmConexoes.ShowModal;

         if FrmConexoes.tag = 1 then
            exit;
      finally
         FreeAndNil(FrmConexoes);
      end;
  end;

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

procedure TFrmControleVersao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_F4) then
  begin
    btnAtualizar.Click;
    Exit;
  end
  else
  if (key = VK_ESCAPE) then
  begin
    btnSair.Click;
    Exit;
  end;

end;

procedure TFrmControleVersao.FormShow(Sender: TObject);
begin
  DMControleVersao.fdqryLISTA_CONTROLE_VERSAO.Open();
end;

end.
