unit UFtrDemonstrativo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit, JvBaseEdits,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.Mask, JvExMask, cxTextEdit, JvExStdCtrls, JvCombobox;

type
  TFrmFtrDemonstrativo = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl3: TLabel;
    cbbStatus: TJvComboBox;
    edtNumeroNF: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    lbl11: TLabel;
    btnPesquisarCliente: TSpeedButton;
    cbbCliente: TcxLookupComboBox;
    lbl2: TLabel;
    edtDemonstrativo: TcxTextEdit;
    lbl4: TLabel;
    edtVenda: TcxTextEdit;
    lbl5: TLabel;
    lbl6: TLabel;
    btnPesquisarVendedor: TSpeedButton;
    cbbVendedor: TcxLookupComboBox;
    lbl7: TLabel;
    lbl12: TLabel;
    edtDescricaoFormaPagto: TcxTextEdit;
    edtFormaPagto: TJvComboEdit;
    edtAjuste: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtFormaPagtoExit(Sender: TObject);
    procedure edtFormaPagtoButtonClick(Sender: TObject);
    procedure edtFormaPagtoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosFormaPagto();
  public
    { Public declarations }
  end;

var
  FrmFtrDemonstrativo: TFrmFtrDemonstrativo;
  vStatus, vDemonstrativo, vVenda, vNumeroNF, vCliente, vVendedor, vFormaPagto, vAjuste: string;
  vDataInicial, vDataFinal: TDate;
implementation

{$R *.dfm}

uses UClassCliente, UClassGlobal, UClassFormaPagto,
  UntPesquisar, {UClassDemonstrativo,} UClassVendedor, UDMVendedor, UDMCliente;

{ TFrmFtrDemonstrativo }


procedure TFrmFtrDemonstrativo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
  UClassVendedor.FecharQueryPesquisa;
  Self.Close;
end;

procedure TFrmFtrDemonstrativo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassDemonstrativo.FiltrarQueryDemonstrativo(vStatus, vDemonstrativo, vVenda, vNumeroNF, vCliente, vVendedor, vFormaPagto, vAjuste, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrDemonstrativo.CarregarDadosFormaPagto;
var
  vFormaPagto: TFormaPagto;
begin
  edtDescricaoFormaPagto.Clear;
  if (edtFormaPagto.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(StrToInt(edtFormaPagto.Text));
  edtDescricaoFormaPagto.Text := vFormaPagto.FpgDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vFormaPagto.FpgId = 0) then
    begin
      edtFormaPagto.Clear;
      edtFormaPagto.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
  end;
end;

procedure TFrmFtrDemonstrativo.edtFormaPagtoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtFormaPagto.Text := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsString;
        CarregarDadosFormaPagto;
      end
      else
         edtFormaPagto.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrDemonstrativo.edtFormaPagtoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPagto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrDemonstrativo.edtFormaPagtoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (edtFormaPagto.Text = EmptyStr)) then
    edtFormaPagtoButtonClick(self);
end;

procedure TFrmFtrDemonstrativo.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vStatus          := EmptyStr;
  vDemonstrativo   := EmptyStr;
  vVenda           := EmptyStr;
  vNumeroNF        := EmptyStr;
  vCliente         := EmptyStr;
  vVendedor        := EmptyStr;
  vFormaPagto      := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;
  vAjuste          := EmptyStr;
  cbbStatus.SetFocus;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
  // Abrir Query Pesquisa Vendedor para Lookup
  UClassVendedor.AbrirQueryPesquisa;
end;

procedure TFrmFtrDemonstrativo.PreencherFiltros;
begin
  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
  end;

  vDemonstrativo      := edtDemonstrativo.Text;
  vVenda              := edtVenda.Text;
  vNumeroNF           := edtNumeroNF.Text;

  if (cbbCliente.Text <> EmptyStr) then
    vCliente   := cbbCliente.Properties.ListSource.DataSet.FieldByName('cli_id').AsString
  else
    vCliente := EmptyStr;

  if (cbbVendedor.Text <> EmptyStr) then
    vVendedor   := cbbVendedor.Properties.ListSource.DataSet.FieldByName('vdr_id').AsString
  else
    vVendedor := EmptyStr;

  vFormaPagto := edtFormaPagto.Text;

  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;
  vAjuste       := edtAjuste.Text;
end;

end.
