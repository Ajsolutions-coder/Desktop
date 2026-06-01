unit UFtrPagamento;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxEdit, Vcl.Mask, JvToolEdit,
  cxTextEdit, JvCombobox,
  UClassPagamento, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, JvExMask, JvExStdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrPagamento = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDocumento: TGroupBox;
    edtDocumento: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    grpOrigem: TGroupBox;
    cbbOrigem: TJvComboBox;
    grpNumeroOrigem: TGroupBox;
    edtOrigemNumero: TcxTextEdit;
    pnl2: TPanel;
    pnl3: TPanel;
    grpFornecedor: TGroupBox;
    edtCodFornecedor: TJvComboEdit;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    grpDataVencto: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    grpPgto: TGroupBox;
    Label1: TLabel;
    edtPgtoInicial: TJvDateEdit;
    edtPgtoFinal: TJvDateEdit;
    Label2: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnPesquisarFornecedorClick(Sender: TObject);
    procedure edtCodFornecedorButtonClick(Sender: TObject);
    procedure edtCodFornecedorExit(Sender: TObject);
    procedure edtCodFornecedorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure PreencherObjPagamento();
    procedure CarregarDadosFornecedor;
  public
    { Public declarations }
  end;

var
  FrmFtrPagamento: TFrmFtrPagamento;
  ObjPagamento: TPagamento;
  ObjPagamentoItem: TPagamentoItem;

implementation

{$R *.dfm}

uses UDMFornecedor, UClassFornecedor, UClassGlobal, UDMPagamento, UntPesquisar;

{ TFrmFtrPagamento }

procedure TFrmFtrPagamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmFtrPagamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherObjPagamento();
    if (edtEmissaoFinal.Date < edtEmissaoInicial.Date) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      edtVenctoFinal.SetFocus;
      raise Exception.Create('Data Vencimento Final não pode ser menor que a Data Vencimento Inicial - VERIFIQUE!!!');
    end;
    UClassPagamento.FiltrarQuery(ObjPagamento, ObjPagamentoItem);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryLISTA_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPagamento.btnPesquisarFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtFor_Nome_RazaoSocial.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_RSOCIAL_NOME.AsString;
      edtCodFornecedor.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmFtrPagamento.CarregarDadosFornecedor;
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

procedure TFrmFtrPagamento.edtCodFornecedorButtonClick(Sender: TObject);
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
        edtCodFornecedor.SetFocus;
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

procedure TFrmFtrPagamento.edtCodFornecedorExit(Sender: TObject);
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

procedure TFrmFtrPagamento.edtCodFornecedorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
//  if (Key = VK_RETURN) and (edtCodFornecedor.text = EmptyStr) then
//    edtCodFornecedorButtonClick(self);
end;

procedure TFrmFtrPagamento.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  ObjPagamento     := TPagamento.Create;
  ObjPagamentoItem := TPagamentoItem.Create;

  // Abrir Query Pesquisa Fornecedor para Lookup
  UClassFornecedor.AbrirQueryPesquisa;

  cbbStatus.SetFocus;
end;

procedure TFrmFtrPagamento.PreencherObjPagamento;
begin
  ObjPagamento.PagDocumento := edtDocumento.Text;

  if (edtCodFornecedor.Text <> EmptyStr) then
    ObjPagamento.PagFornecedor   := StrToInt(edtCodFornecedor.Text);

  case cbbStatus.ItemIndex of
    0 : ObjPagamento.PagStatus := 'TODOS';
    1 : ObjPagamento.PagStatus := 'AB';
    2 : ObjPagamento.PagStatus := 'PB';
    3 : ObjPagamento.PagStatus := 'BX';
    4 : ObjPagamento.PagStatus := 'CN';
  end;

  case cbbTipo.ItemIndex of
    0 : ObjPagamento.PagTipo := 'TODOS';
    1 : ObjPagamento.PagTipo := 'DP';
    2 : ObjPagamento.PagTipo := 'CR';
    3 : ObjPagamento.PagTipo := 'JR';
  end;

  case cbbOrigem.ItemIndex of
    0 : ObjPagamento.PagOrigem := 'TODOS';
    1 : ObjPagamento.PagOrigem := 'MANUAL';
    2 : ObjPagamento.PagOrigem := 'BD.PAG';
  end;

  ObjPagamento.PagIdOrigem          := StrToIntDef(edtOrigemNumero.Text, 0);
  ObjPagamento.PagDtEmissaoIni      := edtEmissaoInicial.Date;
  ObjPagamento.PagDtEmissaoFinal    := edtEmissaoFinal.Date;
  ObjPagamento.PagDtVenctoIni       := edtVenctoInicial.Date;
  ObjPagamento.PagDtVenctoFinal     := edtVenctoFinal.Date;
  ObjPagamentoItem.PitDtAcaoInicial := edtPgtoInicial.Date;
  ObjPagamentoItem.PitDtAcaoFinal   := edtPgtoFinal.Date;

end;

end.
