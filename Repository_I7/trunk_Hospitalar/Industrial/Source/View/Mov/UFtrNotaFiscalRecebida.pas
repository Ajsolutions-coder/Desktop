unit UFtrNotaFiscalRecebida;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer, cxEdit, JvToolEdit,
  cxDBLookupComboBox, Vcl.Buttons,
  Vcl.StdCtrls, Vcl.Mask, cxTextEdit, JvCombobox,
  Vcl.ComCtrls,
  Vcl.ExtCtrls, UClassNaturezaOperacao, UClassCliente, UClassFornecedor,
  UntPesquisar, UDMFornecedor, UDMCliente, UClassGlobal,
  UClassNotaFiscalRecebida, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, JvExMask, JvExStdCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmFtrNotaFiscalRecebida = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grp1: TGroupBox;
    edtNumero: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    pnl2: TPanel;
    grp2: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    edtDescricaoNatOp: TcxTextEdit;
    edtCFOP: TcxTextEdit;
    edtNaturezaOp: TJvComboEdit;
    pnl3: TPanel;
    grp4: TGroupBox;
    cbbDestinatario: TJvComboBox;
    pnl4: TPanel;
    grp5: TGroupBox;
    cbbTipoProduto: TJvComboBox;
    grp6: TGroupBox;
    edtChassi: TcxTextEdit;
    Label2: TLabel;
    lblChassi: TLabel;
    grpEscolha: TGroupBox;
    edtCodigo: TJvComboEdit;
    edtNome: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtNaturezaOpButtonClick(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
    procedure cbbDestinatarioChange(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cbbTipoProdutoChange(Sender: TObject);
    procedure edtNaturezaOpExit(Sender: TObject);
    procedure edtNaturezaOpKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCodigoButtonClick(Sender: TObject);
    procedure edtCodigoExit(Sender: TObject);
    procedure cbbDestinatarioExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosNatOp();
    procedure CarregarDadosCliente;
    procedure CarregarDadosFornecedor;
    procedure AjustarControleTela();
    procedure PesquisaCliente;
    procedure PesquisaFornecedor;
  public
    { Public declarations }
  end;

var
  FrmFtrNotaFiscalRecebida: TFrmFtrNotaFiscalRecebida;
  vStatus, vNumero, vDestinatario, vCliente, vFornecedor, vNatOp, vTipoProd, vChassi: string;
  vDataInicial, vDataFinal: TDate;
  vTipo: Integer;

implementation

{$R *.dfm}

{ TFrmFtrNotaRecebida }

procedure TFrmFtrNotaFiscalRecebida.AjustarControleTela;
begin

  if (cbbDestinatario.ItemIndex = 0) then
  begin
    edtCodigo.Clear;
    edtNome.Clear;
    grpEscolha.Visible := False;
  end;

  if (vTipo <> cbbDestinatario.ItemIndex) then
  begin
    edtCodigo.Clear;
    edtNome.Clear;
  end;

  if (cbbDestinatario.ItemIndex = 1) then
  begin
    grpEscolha.Caption := '| Escolha o Cliente |';
    grpEscolha.Visible := True;
  end
  else
  if (cbbDestinatario.ItemIndex = 2) then
  begin
    grpEscolha.Caption := '| Escolha o Fornecedor |';
    grpEscolha.Visible := True;
  end;

  lblChassi.Visible := cbbTipoProduto.ItemIndex = 2;
  edtChassi.Visible := cbbTipoProduto.ItemIndex = 2;
end;

procedure TFrmFtrNotaFiscalRecebida.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
  UClassFornecedor.FecharQueryPesquisa;
  Self.Close;
end;

procedure TFrmFtrNotaFiscalRecebida.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassNotaFiscalRecebida.FiltrarQueryNotaFiscal(vStatus, vNumero, vNatOp, vDestinatario, vCliente, vFornecedor, vTipoProd, vChassi, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNotaFiscalRecebida.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNome.Clear;
  if (edtCodigo.Text = EmptyStr) then
  begin
    edtNome.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToIntDef(edtCodigo.Text, 0));
  try
    edtNome.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodigo.Clear;
      edtNome.Clear;
      edtCodigo.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFtrNotaFiscalRecebida.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  edtNome.Clear;
  if (edtCodigo.Text = EmptyStr) then
  begin
    edtNome.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToIntDef(edtCodigo.Text, 0));
  try
    edtNome.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtCodigo.Clear;
      edtNome.Clear;
      edtCodigo.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmFtrNotaFiscalRecebida.CarregarDadosNatOp;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  if (edtNaturezaOp.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtNaturezaOp.Text));
  edtCFOP.Text := vNaturezaOperacao.NopCfop;
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricaoNF;
  if (Acao = 'I') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      edtNaturezaOp.Clear;
      edtNaturezaOp.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'E') then
    begin
      edtNaturezaOp.Clear;
      edtCFOP.Clear;
      edtDescricaoNatOp.Clear;
      edtNaturezaOp.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de RECEBIMENTO');
    end;
  end;
end;

procedure TFrmFtrNotaFiscalRecebida.cbbDestinatarioChange(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
end;

procedure TFrmFtrNotaFiscalRecebida.cbbDestinatarioExit(Sender: TObject);
begin
  inherited;
  vTipo := cbbDestinatario.ItemIndex;
end;

procedure TFrmFtrNotaFiscalRecebida.cbbTipoProdutoChange(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
end;

procedure TFrmFtrNotaFiscalRecebida.edtCodigoButtonClick(Sender: TObject);
begin
  inherited;
  if (cbbDestinatario.ItemIndex = 1) then
    PesquisaCliente
  else
  if (cbbDestinatario.ItemIndex = 2) then
    PesquisaFornecedor;
end;

procedure TFrmFtrNotaFiscalRecebida.edtCodigoExit(Sender: TObject);
begin
  inherited;
  try
    if (cbbDestinatario.ItemIndex = 1) then
      CarregarDadosCliente
    else
    if (cbbDestinatario.ItemIndex = 2) then
      CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNotaFiscalRecebida.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TFrmFtrNotaFiscalRecebida.edtNaturezaOpButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('R'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNaturezaOp.Text := UClassNaturezaOperacao.RetornarQueryPesquisa('R').FieldByName('nop_id').AsString;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNotaFiscalRecebida.edtNaturezaOpExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNotaFiscalRecebida.edtNaturezaOpKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (edtNaturezaOp.Text = EmptyStr)) then
    edtNaturezaOpButtonClick(self);
end;

procedure TFrmFtrNotaFiscalRecebida.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vStatus          := EmptyStr;
  vNumero          := EmptyStr;
  vDestinatario    := EmptyStr;
  vCliente         := EmptyStr;
  vFornecedor      := EmptyStr;
  vNatOp           := EmptyStr;
  vTipoProd        := EmptyStr;
  vChassi          := EmptyStr;

  vDataInicial  := 0;
  vDataFinal    := 0;

  cbbStatus.SetFocus;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
  // Abrir Query Pesquisa Fornecedor para Lookup
  UClassFornecedor.AbrirQueryPesquisa;

  AjustarControleTela;
end;

procedure TFrmFtrNotaFiscalRecebida.PesquisaCliente;
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigo.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        edtCodigo.SetFocus;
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

procedure TFrmFtrNotaFiscalRecebida.PesquisaFornecedor;
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigo.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsString;
        CarregarDadosFornecedor;
        edtCodigo.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNotaFiscalRecebida.PreencherFiltros;
begin
  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'D';
    2 : vStatus := 'S';
  end;

  vNumero      := edtNumero.Text;
  vNatOp := edtNaturezaOp.Text;

  case cbbDestinatario.ItemIndex of
    0 : vDestinatario := EmptyStr;
    1 : vDestinatario := 'C';
    2 : vDestinatario := 'F';
  end;

  if (cbbDestinatario.ItemIndex = 1) then
  begin
    if (edtCodigo.Text <> EmptyStr) then
      vCliente   := edtCodigo.Text
    else
      vCliente := EmptyStr;
  end;

  if (cbbDestinatario.ItemIndex = 2) then
  begin
    if (edtCodigo.Text <> EmptyStr) then
      vFornecedor   := edtCodigo.Text
    else
      vFornecedor := EmptyStr;
  end;

  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;

  case cbbTipoProduto.ItemIndex of
    0 : vTipoProd := EmptyStr;
    1 : vTipoProd := 'S';
    2 : vTipoProd := 'V';
  end;

  vChassi := edtChassi.Text;
end;

end.
