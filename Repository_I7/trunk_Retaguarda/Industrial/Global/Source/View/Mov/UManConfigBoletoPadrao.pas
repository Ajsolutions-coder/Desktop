unit UManConfigBoletoPadrao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel, cxDBLabel, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB,
  cxDBData, cxCheckBox, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid;

type
  TfrmManConfigBoletoPadrao = class(TFrmManPadrao)
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1BOLC_PADRAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_CEDENTE_CONVENIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_CARTEIRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_BANCO_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_CEDENTE_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_CEDENTE_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManConfigBoletoPadrao: TfrmManConfigBoletoPadrao;

implementation

uses
  UDMBoleto, UClassBoleto;

{$R *.dfm}

procedure TfrmManConfigBoletoPadrao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
  Self.Close;
end;

procedure TfrmManConfigBoletoPadrao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  UClassBoleto.AlterarPadraoOutrasConf(DMBoleto.fdqryLISTA_BOLETO_CONFBOLC_ID.AsInteger);
  UClassBoleto.AlterarPadraoOutrasConf(DMBoleto.fdqryLISTA_BOLETO_CONFBOLC_ID.AsInteger, True);

  UClassBoleto.AlterarPadraoBoletoConf(DMBoleto.fdqryLISTA_BOLETO_CONFBOLC_ID.AsInteger);
  UClassBoleto.AlterarPadraoBoletoConf(DMBoleto.fdqryLISTA_BOLETO_CONFBOLC_ID.AsInteger, True);
  Self.Close;
  ModalResult := mrOk;
end;

procedure TfrmManConfigBoletoPadrao.FormShow(Sender: TObject);
begin
  inherited;
  UClassBoleto.AbrirQueryConf;
  cxgrdCadastro.SetFocus;
end;

end.
