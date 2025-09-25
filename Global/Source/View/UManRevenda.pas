unit UManRevenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox,
  cxTextEdit, cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,DB;

type
  TfrmManRevenda = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label3: TLabel;
    Label21: TLabel;
    dbedtREV_NOME: TcxDBTextEdit;
    dbcbbREV_STATUS: TJvDBComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure ApplicationEventsException(Sender: TObject; E: Exception);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
  public
    { Public declarations }
  end;

var
  frmManRevenda: TfrmManRevenda;

implementation

uses
  UCadRevenda, UDMLicencas;

{$R *.dfm}

procedure TfrmManRevenda.AjustarControlesTela;
begin
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');

  if (Acao = 'I') or (Acao = 'A') then
    dbedtREV_NOME.SetFocus;

  if (Acao = 'I') then
  begin
    DMLicencas.fdqryLISTA_REVENDAREV_STATUS.AsString := 'A';
    DMLicencas.fdqryLISTA_REVENDAREV_SELECIONADO.AsString := 'N';
  end;
end;

procedure TfrmManRevenda.ApplicationEventsException(Sender: TObject;
  E: Exception);
begin
  inherited;
  MessageDlg(E.Message, mtWarning, [mbOK], 0);
  Self.Close;
end;

procedure TfrmManRevenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  DMLicencas.fdqryLISTA_REVENDA.Cancel;
  Self.Close;
end;

procedure TfrmManRevenda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (DMLicencas.fdqryLISTA_REVENDA.State in [dsInsert, dsEdit]) then
    DMLicencas.fdqryLISTA_REVENDA.Post;
  if DMLicencas.fdtrnsBase.Active then
    DMLicencas.fdtrnsBase.Commit;
  Self.Close;
end;

procedure TfrmManRevenda.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControlesTela;
end;

end.
