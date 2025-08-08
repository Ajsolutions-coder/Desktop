unit URelAcertoEstoque;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao,
  cxEdit,











  cxTextEdit, JvToolEdit, Vcl.StdCtrls, Vcl.Mask,
  JvCombobox,
  Vcl.ComCtrls, Vcl.ExtCtrls, system.DateUtils, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, JvExMask, JvExStdCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmRelAcertoEstoque = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDataTroca: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl3: TPanel;
    grp1: TGroupBox;
    edtCodigoProduto: TJvComboEdit;
    edtDescricaProduto: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoProdutoButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosProduto;
    procedure PreencherFiltros;
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  frmRelAcertoEstoque: TfrmRelAcertoEstoque;
  vStatus, vCodigoProduto, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UntPesquisar, UClassProduto, UDMProduto, UClassGlobal, UClassAcertoEstoque,
  UDMAcertoEstoque;

procedure TfrmRelAcertoEstoque.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmRelAcertoEstoque.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      GerarRelatorio;
    finally
      UClassAcertoEstoque.FecharQueryRelatorio
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelAcertoEstoque.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaProduto.Clear;
  if (edtCodigoProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigoProduto.Text));
  try
    edtDescricaProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaProduto.Clear;
      edtCodigoProduto.SetFocus;
      raise Exception.Create('Produto informado não cadastrado.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmRelAcertoEstoque.edtCodigoProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtCodigoProduto.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelAcertoEstoque.edtCodigoProdutoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelAcertoEstoque.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  tsConfRDPrint.TabVisible := False;

  vStatus           := EmptyStr;
  vCodigoProduto    := EmptyStr;
  vFiltro           := EmptyStr;
  vDataInicial      := 0;
  vDataFinal        := 0;

  edtDataInicial.SetFocus;
end;

procedure TfrmRelAcertoEstoque.GerarRelatorio;
begin
  //Abrir a query do relatório
  UClassAcertoEstoque.FiltrarQueryRelatorio(vStatus, vCodigoProduto, vDataInicial, vDataFinal);
  if (DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.RecordCount > 0) then
    begin
      DMAcertoEstoque.frxrprtREL_ACERTO_ESTOQUE.variables['vTituloRelatorio'] := QuotedStr('Listagem Acerto de Estoque');
      DMAcertoEstoque.frxrprtREL_ACERTO_ESTOQUE.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text + vFiltro);
      DMAcertoEstoque.frxrprtREL_ACERTO_ESTOQUE.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMAcertoEstoque.frxrprtREL_ACERTO_ESTOQUE.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMAcertoEstoque.frxrprtREL_ACERTO_ESTOQUE.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                 '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                 '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMAcertoEstoque.frxrprtREL_ACERTO_ESTOQUE.ShowReport();
    end
  else
    MessageDlg('Nenhum registro encontrado!', mtInformation, [mbOK], 0)
end;

procedure TfrmRelAcertoEstoque.PreencherFiltros;
begin
  if cbbStatus.ItemIndex = 0 then
  begin
    vStatus := EmptyStr;
    vFiltro := ' \ Status: TODOS';
  end;
  if cbbStatus.ItemIndex = 1 then
  begin
    vStatus := 'A';
    vFiltro := ' \ Status: ATIVOS';
  end;
  if cbbStatus.ItemIndex = 2 then
  begin
    vStatus := 'C';
    vFiltro := ' \ Status: CANCELADOS';
  end;
  vCodigoProduto    := edtCodigoProduto.Text;
  vDataInicial      := edtDataInicial.Date;
  vDataFinal        := edtDataFinal.Date;
end;

end.
