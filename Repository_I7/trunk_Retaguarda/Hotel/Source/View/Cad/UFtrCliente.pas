unit UFtrCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvExStdCtrls, JvCombobox, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Mask,
  JvExMask, JvToolEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray;

type
  TfrmFtrCliente = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipoPessoa: TGroupBox;
    cbbTipoPessoa: TJvComboBox;
    grpCodigoCliente: TGroupBox;
    edtCodigo: TcxTextEdit;
    grpIeRg: TGroupBox;
    edtIeRg: TcxTextEdit;
    pnl2: TPanel;
    grpCnpjCpf: TGroupBox;
    edtCnpjCpf: TcxTextEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure PreencherFiltros;
  public
    { Public declarations }
  end;

var
  frmFtrCliente: TfrmFtrCliente;
  vCodigo, vStatus, vTipoPessoa, vIeRg, vCnpjCpf, vCidade, vTabelaPreco, vVendedor: string;

implementation

{$R *.dfm}

uses UClassCidade, UntPesquisar, UClassCliente, UDMCidade, UClassGlobal;

procedure TfrmFtrCliente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrCliente.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    UClassCliente.FiltrarQueryCliente(vCodigo, vStatus, vTipoPessoa, vIeRg, vCnpjCpf, vCidade, vTabelaPreco, vVendedor);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrCliente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassCidade.FecharQueryLista;
end;

procedure TfrmFtrCliente.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
  UClassCidade.AbrirQueryLista;
end;

procedure TfrmFtrCliente.PreencherFiltros;
begin
  vCodigo      := EmptyStr;
  vStatus      := EmptyStr;
  vTipoPessoa  := EmptyStr;
  vIeRg        := EmptyStr;
  vCnpjCpf     := EmptyStr;
  vCidade      := EmptyStr;
  vTabelaPreco := EmptyStr;
  vVendedor    := EmptyStr;

  vCodigo := edtCodigo.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  case cbbTipoPessoa.ItemIndex of
    0 : vTipoPessoa := EmptyStr;
    1 : vTipoPessoa := 'F';
    2 : vTipoPessoa := 'J';
  end;

  vIeRg    := edtIeRg.Text;
  vCnpjCpf := edtCnpjCpf.Text;

  if (cbbCidade.Text <> EmptyStr) then
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsString;
end;

end.
