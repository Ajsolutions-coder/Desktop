unit UFtrVendedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxTextEdit, JvExStdCtrls, JvCombobox, dxSkinsCore,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus,
  cxButtons;

type
  TfrmFtrVendedor = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipoPessoa: TGroupBox;
    cbbTipoPessoa: TJvComboBox;
    grpCodigoFornecedor: TGroupBox;
    edtCodigo: TcxTextEdit;
    grpIeRg: TGroupBox;
    edtIeRg: TcxTextEdit;
    pnl2: TPanel;
    grpCnpjCpf: TGroupBox;
    edtCnpjCpf: TcxTextEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
  public
    { Public declarations }
  end;

var
  frmFtrVendedor: TfrmFtrVendedor;
  vCodigo, vStatus, vTipoPessoa, vIeRg, vCnpjCpf, vCidade: string;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCidade, UDMCidade, UClassVendedor;

procedure TfrmFtrVendedor.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrVendedor.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    UClassVendedor.FiltrarQueryVendedor(vCodigo, vStatus, vTipoPessoa, vIeRg, vCnpjCpf, vCidade);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrVendedor.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
  UClassCidade.AbrirQueryLista;
end;

procedure TfrmFtrVendedor.PreencherFiltros;
begin
  vCodigo      := EmptyStr;
  vStatus      := EmptyStr;
  vTipoPessoa  := EmptyStr;
  vIeRg        := EmptyStr;
  vCnpjCpf     := EmptyStr;
  vCidade      := EmptyStr;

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
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsString
  else
    vCidade := EmptyStr;
end;

end.
