unit UFtrBorderoResiduo;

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
  cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit, JvExStdCtrls,
  JvCombobox, cxTextEdit, Vcl.Mask, JvExMask, dxSkinBasic, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrBorderoResiduo = class(TFrmManPadrao)
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    edtCliente: TJvComboEdit;
    edtClienteNome: TcxTextEdit;
    pnlTop: TPanel;
    grpDocumento: TGroupBox;
    edtDocumento: TcxTextEdit;
    grpDataTroca: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    grpCodBordero: TGroupBox;
    edtCodigoBordero: TcxTextEdit;
    grpFornecedor: TGroupBox;
    edtFornecedor: TJvComboEdit;
    edtFornecedorNome: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure edtClienteButtonClick(Sender: TObject);
    procedure edtClienteExit(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cbbTipoChange(Sender: TObject);
    procedure edtFornecedorButtonClick(Sender: TObject);
    procedure edtFornecedorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtFornecedorExit(Sender: TObject);
    procedure cbbTipoExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCliente;
    procedure CarregarDadosFornecedor;
    procedure HabilitaClienteFornecedor;
  public
    { Public declarations }
  end;

var
  FrmFtrBorderoResiduo: TFrmFtrBorderoResiduo;
  vBordero, vCliente, vFornecedor, vDocumento, vTipo, vStatus: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassCliente, UntPesquisar, UDMCliente, UClassGlobal,
  UClassBorderoResiduo, UClassFornecedor, UDMFornecedor;

procedure TFrmFtrBorderoResiduo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrBorderoResiduo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassBorderoResiduo.FiltrarQueryBorderoResiduo(vStatus, vTipo, vBordero, vDocumento, vCliente, vFornecedor, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoResiduo.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCliente.Text = EmptyStr) then
  begin
    edtClienteNome.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCliente.Text));
  try
    edtClienteNome.Text := vCliente.CliRSocialNome;
    begin
      if (vCliente.CliId = 0) then
      begin
        edtCliente.Clear;
        edtClienteNome.Clear;
        edtCliente.SetFocus;
        raise Exception.Create('Cliente informado não existe.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFtrBorderoResiduo.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (edtFornecedor.Text = EmptyStr) then
  begin
    edtFornecedorNome.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtFornecedor.Text));
  try
    edtFornecedorNome.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtFornecedor.Clear;
      edtFornecedorNome.Clear;
      edtFornecedor.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmFtrBorderoResiduo.cbbTipoChange(Sender: TObject);
begin
  inherited;
  if (cbbTipo.ItemIndex = 1) then
  begin
    edtCliente.Enabled := True;
    edtFornecedor.Enabled := False;
    edtFornecedor.Clear;
    edtFornecedorNome.Clear;
  end
  else
  if (cbbTipo.ItemIndex = 2) then
  begin
    edtCliente.Enabled := False;
    edtFornecedor.Enabled := True;
    edtCliente.Clear;
    edtClienteNome.Clear;
  end
  else
  begin
    edtCliente.Clear;
    edtClienteNome.Clear;
    edtFornecedor.Clear;
    edtFornecedorNome.Clear;
    edtCliente.Enabled := False;
    edtFornecedor.Enabled := False;
  end;
end;

procedure TFrmFtrBorderoResiduo.cbbTipoExit(Sender: TObject);
begin
  inherited;
  HabilitaClienteFornecedor;
end;

procedure TFrmFtrBorderoResiduo.edtClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoResiduo.edtClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoResiduo.edtClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCliente.text = EmptyStr) then
    edtClienteButtonClick(self);
end;

procedure TFrmFtrBorderoResiduo.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmFtrBorderoResiduo.edtFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 835, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtFornecedor.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryLISTA_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoResiduo.edtFornecedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoResiduo.edtFornecedorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtFornecedor.text = EmptyStr) then
    edtFornecedorButtonClick(self);
end;

procedure TFrmFtrBorderoResiduo.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vBordero      := EmptyStr;
  vCliente      := EmptyStr;
  vFornecedor   := EmptyStr;
  vDocumento    := EmptyStr;
  vStatus       := EmptyStr;
  vTipo         := EmptyStr;

  vDataInicial  := 0;
  vDataFinal    := 0;

  edtDataInicial.SetFocus;

  HabilitaClienteFornecedor;
end;

procedure TFrmFtrBorderoResiduo.HabilitaClienteFornecedor;
begin
  //Todos
  if (cbbTipo.ItemIndex = 0) then
  begin
    grpCliente.Enabled := False;
    grpFornecedor.Enabled := False;
    edtCliente.Clear;
    edtClienteNome.Clear;
    edtFornecedor.Clear;
    edtFornecedorNome.Clear;
  end;
  //Recebimentos
  if (cbbTipo.ItemIndex = 1) then
  begin
    grpCliente.Enabled := True;
    grpFornecedor.Enabled := False;
    edtFornecedor.Clear;
    edtFornecedorNome.Clear;
  end;
  //Pagamentos
  if (cbbTipo.ItemIndex = 2) then
  begin
    grpCliente.Enabled := False;
    grpFornecedor.Enabled := True;
    edtCliente.Clear;
    edtClienteNome.Clear;
  end;
end;

procedure TFrmFtrBorderoResiduo.PreencherFiltros;
begin
  vBordero := edtCodigoBordero.Text;
  if (edtCliente.Text <> EmptyStr) then
    vCliente := edtCliente.Text
  else
    vCliente := EmptyStr;

  if (edtFornecedor.Text <> EmptyStr) then
    vFornecedor := edtFornecedor.Text
  else
    vFornecedor := EmptyStr;

  vDocumento := edtDocumento.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
  end;

  case cbbTipo.ItemIndex of
    0 : vTipo := EmptyStr;
    1 : vTipo := 'R';
    2 : vTipo := 'P';
  end;

  vDataInicial  := edtDataInicial.Date;
  vDataFinal    := edtDataFinal.Date;
end;

end.
