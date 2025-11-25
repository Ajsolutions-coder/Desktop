unit URelContasPagar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvToolEdit, Vcl.Mask, JvExMask, JvExStdCtrls,
  JvCombobox, System.DateUtils, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxTextEdit;

type
  TfrmRelContasPagar = class(TFrmRelPadrao)
    pnlFiltro1: TPanel;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl5: TLabel;
    lbl7: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpFiltrar: TGroupBox;
    cbbTipoData: TJvComboBox;
    pnlFiltro2: TPanel;
    grpFornecedor: TGroupBox;
    edtNomeFornecedor: TEdit;
    edtCodigoFornecedor: TJvComboEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpOrdem: TGroupBox;
    cbbQuebra: TJvComboBox;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoFornecedorButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoFornecedorExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure GerarRelatorio;
    procedure PreencherFiltros;
    procedure CarregarDadosFornecedor;
  public
    { Public declarations }
  end;

var
  frmRelContasPagar: TfrmRelContasPagar;
  vTipoData, vStatus, vSistema, vFornecedor, vQuebra: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UDMPagamento, UClassPagamento, UClassFornecedor, UDMFornecedor,
  UClassGlobal, UntPesquisar;

procedure TfrmRelContasPagar.btnConfirmarClick(Sender: TObject);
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
      if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
        UClassPagamento.FecharQueryRelPgtoSintetico
      else
        UClassPagamento.FecharQueryRelPgtoAnalitico;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelContasPagar.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (edtCodigoFornecedor.Text = EmptyStr) then
  begin
    edtNomeFornecedor.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtCodigoFornecedor.Text));
  try
    edtCodigoFornecedor.Text := IntToStr(vFornecedor.ForId);
    edtNomeFornecedor.Text := vFornecedor.ForRSocialNome;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TfrmRelContasPagar.edtCodigoFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFornecedor.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsString;
        CarregarDadosFornecedor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoFornecedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelContasPagar.edtCodigoFornecedorExit(Sender: TObject);
begin
  inherited;
  CarregarDadosFornecedor;
end;

procedure TfrmRelContasPagar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFornecedor.FecharQueryPesquisa;
end;

procedure TfrmRelContasPagar.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipoRelatorio.SetFocus;
  // Abrir Query Pesquisa fornecedor para Lookup
  UClassFornecedor.AbrirQueryPesquisa;
end;

procedure TfrmRelContasPagar.GerarRelatorio;
begin
  try
    //Abrir Query Filtrando
    if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
    begin
      UClassPagamento.AbrirQueryRelPgtoSintetico(vStatus, vSistema, vFornecedor, vTipoData, vDataInicial, vDataFinal);

      if (DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.RecordCount > 0) then
      begin
        DMPagamento.frxrprtRELATORIO_PGTO_SINTETICO.variables['vTituloRelatorio'] := QuotedStr('Contas a Pagar Sintético por ' + cbbTipoData.Text);
        DMPagamento.frxrprtRELATORIO_PGTO_SINTETICO.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
        DMPagamento.frxrprtRELATORIO_PGTO_SINTETICO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPagamento.frxrprtRELATORIO_PGTO_SINTETICO.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
        DMPagamento.frxrprtRELATORIO_PGTO_SINTETICO.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                            '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                            '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
        DMPagamento.frxrprtRELATORIO_PGTO_SINTETICO.ShowReport();
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0)
    end
    else
    begin
      UClassPagamento.AbrirQueryRelPgtoAnalitico(vStatus, vSistema, vFornecedor, vTipoData, vQuebra, vDataInicial, vDataFinal);

      if (DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.RecordCount > 0) then
      begin
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.variables['vTituloRelatorio'] := QuotedStr('Contas a Pagar Analítico por ' + cbbTipoData.Text);
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.variables['vTipoData']        := QuotedStr(vTipoData);
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.PrepareReport();
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.ShowReport();
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
      end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelContasPagar.PreencherFiltros;
begin
  vStatus      := EmptyStr;
  vSistema     := EmptyStr;
  vTipoData    := EmptyStr;
  vFornecedor  := EmptyStr;
  vQuebra      := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;

  case cbbTipoData.ItemIndex of
    0 : vTipoData := 'E';
    1 : vTipoData := 'V';
    2 : vTipoData := 'P';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'B';
  end;

  case cbbSistema.ItemIndex of
    0 : vSistema := EmptyStr;
    1 : vSistema := 'S';
    2 : vSistema := 'N';
  end;

  case cbbQuebra.ItemIndex of
    0 : vQuebra := 'F';
    1 : vQuebra := 'E';
    2 : vQuebra := 'V';
    3 : vQuebra := 'P';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtCodigoFornecedor.Text <> EmptyStr) then
    vFornecedor   := edtCodigoFornecedor.Text;

end;

end.
