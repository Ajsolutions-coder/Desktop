unit UFtrBoleto;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.ExtCtrls, JvCombobox,
  cxTextEdit, JvToolEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Mask, JvExMask, JvExStdCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons,
  dxSkinWXI, dxUIAClasses;

type
  TFrmFtrBoleto = class(TFrmManPadrao)
    pnlDados1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDocumento: TGroupBox;
    edtDocumento: TcxTextEdit;
    pnlDados3: TPanel;
    grpData: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpTipoData: TGroupBox;
    cbbTipoData: TJvComboBox;
    pnlDados2: TPanel;
    grpOrigem: TGroupBox;
    cbbOrigem: TJvComboBox;
    grpCodigoOrigem: TGroupBox;
    edtOrigemID: TcxTextEdit;
    grpRemessa: TGroupBox;
    edtRemessa: TcxTextEdit;
    grpRecebimento: TGroupBox;
    edtRecebimento: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
  public
    { Public declarations }
  end;

var
  FrmFtrBoleto: TFrmFtrBoleto;
  vDocumento, vStatus, vRemessa, vOrigem, vOrigemID, vTipo, vIdRecebimento: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassBoleto, UClassGlobal;

{ TFrmFtrBoleto }

procedure TFrmFtrBoleto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrBoleto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Data Documento Final não pode ser menor que a Data Documento Inicial - VERIFIQUE!!!');
    end;
    UClassBoleto.FiltrarQueryListaBoletos(vDocumento,
                                          vStatus,
                                          vRemessa,
                                          vOrigem,
                                          vOrigemID,
                                          vTipo,
                                          EmptyStr,
                                          vIdRecebimento,
                                          vDataInicial,
                                          vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBoleto.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vStatus          := EmptyStr;
  vDocumento       := EmptyStr;
  vRemessa         := EmptyStr;
  vOrigem          := EmptyStr;
  vOrigemID        := EmptyStr;
  vTipo            := EmptyStr;
  vIdRecebimento   := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;
  cbbStatus.SetFocus;
end;

procedure TFrmFtrBoleto.PreencherFiltros;
begin
  case (cbbStatus.ItemIndex) of
    0: vStatus := EmptyStr;
    1: vStatus := 'A';
    2: vStatus := 'B';
    3: vStatus := 'E';
    4: vStatus := 'T';
    5: vStatus := 'C';
  end;
  vDocumento := Trim(edtDocumento.Text);
  vIdRecebimento := Trim(edtRecebimento.Text);
  vRemessa := Trim(edtRemessa.Text);

  case (cbbOrigem.ItemIndex) of
    0: vOrigem := EmptyStr;
    1: vOrigem := 'VENDA';
    2: vOrigem := 'PDV';
  end;

  case (cbbTipoData.ItemIndex) of
    0: vTipo := 'B';
    1: vTipo := 'D';
    2: vTipo := 'V';
  end;

  vOrigemID := Trim(edtOrigemID.Text);
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;
end;

end.
