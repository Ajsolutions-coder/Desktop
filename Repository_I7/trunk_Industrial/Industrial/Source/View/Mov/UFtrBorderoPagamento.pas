unit UFtrBorderoPagamento;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxEdit, Vcl.Mask, JvToolEdit,
  cxTextEdit, JvCombobox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, JvExMask, JvExStdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, system.IniFiles;

type
  TFrmFtrBorderoPagamento = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDataEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    pnl2: TPanel;
    grpCodBordero: TGroupBox;
    edtBordero: TcxTextEdit;
    grpDocumento: TGroupBox;
    edtDocumentoPag: TcxTextEdit;
    grpChequeEmitido: TGroupBox;
    edtNumeroChequeEmitido: TcxTextEdit;
    grpChequeRecebido: TGroupBox;
    edtNumeroChequeRecebido: TcxTextEdit;
    pnl3: TPanel;
    grpFornecedor: TGroupBox;
    edtCodFornecedor: TJvComboEdit;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnPesquisarFornecedorClick(Sender: TObject);
    procedure edtCodFornecedorButtonClick(Sender: TObject);
    procedure edtCodFornecedorExit(Sender: TObject);
    procedure edtCodFornecedorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosFornecedor;
    procedure SalvarConfigFiltro();
    procedure CarregarConfigFiltro();
  public
    { Public declarations }
  end;

var
  FrmFtrBorderoPagamento: TFrmFtrBorderoPagamento;
  vBordero, vFornecedor, vDocumentoPag, vNumeroChequeEmitido, vNumeroChequeRecebido, vStatus: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassFornecedor, UClassBorderoPagamento, UClassGlobal,
  UDMBorderoPagamento, UntPesquisar, UDMFornecedor;

procedure TFrmFtrBorderoPagamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassFornecedor.FecharQueryPesquisa;
  Self.Close;
end;

procedure TFrmFtrBorderoPagamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    SalvarConfigFiltro();
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassBorderoPagamento.FiltrarQueryBorderoPagamento(vBordero, vFornecedor, vDocumentoPag, vNumeroChequeEmitido, vNumeroChequeRecebido, vStatus, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryLISTA_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoPagamento.btnPesquisarFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodFornecedor.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_RSOCIAL_NOME.AsString;
      edtCodFornecedor.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmFtrBorderoPagamento.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (edtCodFornecedor.Text = EmptyStr) then
  begin
    edtFor_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtCodFornecedor.Text));
  try
    edtFor_Nome_RazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtCodFornecedor.Clear;
      edtFor_Nome_RazaoSocial.Clear;
      edtCodFornecedor.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmFtrBorderoPagamento.edtCodFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 840, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodFornecedor.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoPagamento.edtCodFornecedorExit(Sender: TObject);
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

procedure TFrmFtrBorderoPagamento.edtCodFornecedorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
//  if (Key = VK_RETURN) and (edtCodFornecedor.text = EmptyStr) then
//    edtCodFornecedorButtonClick(self);
end;

procedure TFrmFtrBorderoPagamento.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TFrmFtrBorderoPagamento.FormShow(Sender: TObject);
begin
  inherited;
//  vBordero      := EmptyStr;
//  vFornecedor   := EmptyStr;
//  vDocumentoPag := EmptyStr;
//  vNumeroChequeEmitido  := EmptyStr;
//  vNumeroChequeRecebido := EmptyStr;
//  vStatus       := EmptyStr;
//
//  vDataInicial  := 0;
//  vDataFinal    := 0;

  CarregarConfigFiltro();

  cbbStatus.SetFocus;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassFornecedor.AbrirQueryPesquisa;
end;

procedure TFrmFtrBorderoPagamento.PreencherFiltros;
begin
  vBordero := edtBordero.Text;
  if (edtCodFornecedor.Text <> EmptyStr) then
    vFornecedor := edtCodFornecedor.Text
  else
    vFornecedor := EmptyStr;

  vDocumentoPag := edtDocumentoPag.Text;
  vNumeroChequeEmitido := edtNumeroChequeEmitido.Text;
  vNumeroChequeRecebido := edtNumeroChequeRecebido.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
  end;

  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;
end;

procedure TFrmFtrBorderoPagamento.SalvarConfigFiltro;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfFtr')) then
    CreateDir(caminhoPasta+ '\ConfFtr');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfFtr\FtrBorderoPagamento.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    Ini.WriteDate('CONF', 'EMISSAO_INICIAL', edtEmissaoInicial.Date);
    Ini.WriteDate('CONF', 'EMISSAO_FINAL', edtEmissaoFinal.Date);
    Ini.WriteString('CONF', 'BORDERO', edtBordero.Text);
    Ini.WriteString('CONF', 'DOCUMENTO', edtDocumentoPag.Text);
    Ini.WriteString('CONF', 'CHEQUE_EMITIDO', edtNumeroChequeEmitido.Text);
    Ini.WriteString('CONF', 'CHEQUE_RECEBIDO', edtNumeroChequeRecebido.Text);
    Ini.WriteString('CONF', 'FORNECEDOR_ID', edtCodFornecedor.Text);
    Ini.WriteString('CONF', 'FORNECEDOR_NOME', edtFor_Nome_RazaoSocial.Text);
  finally
    Ini.Free;
  end;
end;

procedure TFrmFtrBorderoPagamento.CarregarConfigFiltro;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfFtr\BorderoPagamento.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    cbbStatus.ItemIndex          := ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    edtEmissaoInicial.Date       := Ini.ReadDate('CONF', 'EMISSAO_INICIAL', edtEmissaoInicial.Date);
    edtEmissaoFinal.Date         := Ini.ReadDate('CONF', 'EMISSAO_FINAL', edtEmissaoFinal.Date);
    edtBordero.Text              := Ini.ReadString('CONF', 'BORDERO', edtBordero.Text);
    edtDocumentoPag.Text         := Ini.ReadString('CONF', 'DOCUMENTO', edtDocumentoPag.Text);
    edtNumeroChequeEmitido.Text  := Ini.ReadString('CONF', 'CHEQUE_EMITIDO', edtNumeroChequeEmitido.Text);
    edtNumeroChequeRecebido.Text := Ini.ReadString('CONF', 'CHEQUE_RECEBIDO', edtNumeroChequeRecebido.Text);
    edtCodFornecedor.Text        := Ini.ReadString('CONF', 'FORNECEDOR_ID', edtCodFornecedor.Text);
    edtFor_Nome_RazaoSocial.Text := Ini.ReadString('CONF', 'FORNECEDOR_NOME', edtFor_Nome_RazaoSocial.Text);
  finally
    ini.Free;
  end;
end;

end.
