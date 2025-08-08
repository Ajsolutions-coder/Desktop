unit URelPlanoContas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask,
  cxTextEdit, JvExStdCtrls, JvCombobox, System.DateUtils, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue;

type
  TFrmRelPlanoContas = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpValores: TGroupBox;
    cbbValores: TJvComboBox;
    pnl3: TPanel;
    grpPlanoContas: TGroupBox;
    edtCodigoPlano: TJvComboEdit;
    edtDescricaoPlano: TcxTextEdit;
    pnl4: TPanel;
    grpCaixa: TGroupBox;
    edtCodigoCaixa: TJvComboEdit;
    edtNomeCaixa: TcxTextEdit;
    grpTipoRel: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    grpTipoMovimento: TGroupBox;
    cbbTipoMovimento: TJvComboBox;
    pnl2: TPanel;
    grpDataEmissao: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpTipoData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoPlanoButtonClick(Sender: TObject);
    procedure edtCodigoCaixaButtonClick(Sender: TObject);
    procedure edtCodigoCaixaExit(Sender: TObject);
    procedure edtCodigoPlanoExit(Sender: TObject);
    procedure cbbTipoDataExit(Sender: TObject);
    procedure cbbStatusExit(Sender: TObject);

  private
    { Private declarations }
    procedure ImprimirRelatorio();
    procedure ImprimirMovimentacoesBancaria();
    procedure ImprimirMovimentacoesCaixa();
    procedure ImprimirRecebimentos();
    procedure ImprimirPagamentos();
    procedure PreencherFiltros;
    procedure IncrementaLinha();
    procedure CarregarDadosCaixa();
    procedure CarregarDadosPlanoContas();

  public
    { Public declarations }
  end;

var
  FrmRelPlanoContas: TFrmRelPlanoContas;
  vTitulo, vTipoMov, vComValor, vFiltro, vCaixa, vPlanoContas, vStatus, vTipoData, vBanco: string;
  vDataInicial, vDataFinal: TDate;
  vLinha: Integer;

implementation

{$R *.dfm}

uses UClassGlobal, UClassPlanoContas, UDMPlanoContas, UntPesquisar, UClassCaixa,
  UDMCaixa, UClassBanco, UDMBanco;

procedure TFrmRelPlanoContas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros; //Preencho as variaveis necessarias
      if (vDataFinal < vDataInicial) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
      end;
      UClassPlanoContas.AbrirQueryRelatorio(StrToIntDef(vCaixa, 0),
                                                        StrToIntDef(vPlanoContas, 0),
                                                        vTipoMov,
                                                        vComValor,
                                                        vStatus,
                                                        vTipoData,
                                                        vBanco,
                                                        vDataInicial,
                                                        vDataFinal);
      if (DmPlanoContas.fdqryRel_Plano_Contas.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
    finally
      UClassPlanoContas.FecharQueryRelatorio;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPlanoContas.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  edtNomeCaixa.Clear;
  if (edtCodigoCaixa.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(edtCodigoCaixa.Text));
  try
    if (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      edtCodigoCaixa.Clear;
      edtCodigoCaixa.SetFocus;
      Exit;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmRelPlanoContas.CarregarDadosPlanoContas;
Var
  objContaPai: TPlanoConta;
begin
  edtDescricaoPlano.Clear;
  vPlanoContas := EmptyStr;
  if (edtCodigoPlano.Text = EmptyStr) then
    Exit;
  objContaPai := UClassPlanoContas.RetornaDadosPlanoConta(0, Trim(edtCodigoPlano.Text));
  if (objContaPai.pCodigo = '0') then
  begin
    if (Trim(edtCodigoPlano.Text) <> '0') then
    begin
      MessageDlg('Plano de Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
      edtCodigoPlano.Clear;
      edtCodigoPlano.SetFocus;
      Exit;
    end;
  end;
  vPlanoContas           := IntToStr(objContaPai.pId);
  edtCodigoPlano.Text    := objContaPai.pCodigo;
  edtDescricaoPlano.Text := objContaPai.pDescricao;
end;

procedure TFrmRelPlanoContas.cbbStatusExit(Sender: TObject);
begin
  inherited;
  if (cbbStatus.ItemIndex = 2) then
    cbbTipoData.ItemIndex := 2;

  cbbTipoData.Enabled := (cbbStatus.ItemIndex <> 2)
end;

procedure TFrmRelPlanoContas.cbbTipoDataExit(Sender: TObject);
begin
  inherited;
  if (cbbTipoData.ItemIndex = 2) then
    cbbStatus.ItemIndex := 2;
end;

procedure TFrmRelPlanoContas.edtCodigoCaixaButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassCaixa.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCaixa.fdqryLISTA_CAIXA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCaixa.Text := DMCaixa.fdqryLISTA_CAIXACAX_ID.AsString;
      CarregarDadosCaixa;
      edtCodigoCaixa.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryLista;
  end;
end;

procedure TFrmRelPlanoContas.edtCodigoCaixaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPlanoContas.edtCodigoPlanoButtonClick(Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, EmptyStr);
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoPlano.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO.AsString;
      CarregarDadosPlanoContas;
      edtCodigoPlano.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmRelPlanoContas.edtCodigoPlanoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPlanoContas.FormShow(Sender: TObject);
begin
  inherited;
  vPlanoContas := EmptyStr;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
end;

procedure TFrmRelPlanoContas.ImprimirMovimentacoesBancaria;
begin
end;

procedure TFrmRelPlanoContas.ImprimirMovimentacoesCaixa;
begin
end;

procedure TFrmRelPlanoContas.ImprimirPagamentos;
begin
end;

procedure TFrmRelPlanoContas.ImprimirRecebimentos;
begin
end;

procedure TFrmRelPlanoContas.IncrementaLinha();
begin
end;

procedure TFrmRelPlanoContas.ImprimirRelatorio;
begin
end;

procedure TFrmRelPlanoContas.PreencherFiltros;
begin
  vTitulo := EmptyStr;
  vTipoMov   := EmptyStr;
  vComValor := EmptyStr;
  vFiltro := EmptyStr;
  vCaixa  :=   EmptyStr;
  vStatus  :=   EmptyStr;
  vTipoData  :=   EmptyStr;
  vBanco  :=   EmptyStr;
  vDataInicial := 0;
  vDataInicial := 0;

  vTitulo := 'PERIODO: ' + cbbTipoData.Text + ' DE ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text;

  case (cbbTipoMovimento.ItemIndex) of
    0: vTipoMov := EmptyStr;
    1: vTipoMov := 'R';
    2: vTipoMov := 'D';
  end;

  if (vTipoMov <> EmptyStr) then
    vTitulo := vTitulo + ' - MOVIMENTO: ' + cbbTipoMovimento.Text;

  case (cbbValores.ItemIndex) of
    0: vComValor := EmptyStr;
    1: vComValor := 'S';
  end;

  if (vComValor <> EmptyStr) then
    vTitulo := vTitulo + ' - COM VALOR: ' + cbbValores.Text;

  case (cbbStatus.ItemIndex) of
    0: vStatus := 'T';
    1: vStatus := 'A';
    2: vStatus := 'R';
  end;

  if (vStatus <> EmptyStr) then
    vTitulo := vTitulo + ' - STATUS: ' + cbbStatus.Text;

  case (cbbTipoData.ItemIndex) of
    0: vTipoData := 'E';
    1: vTipoData := 'V';
    2: vTipoData := 'R';
  end;

  if (edtCodigoPlano.Text <> EmptyStr) then
  begin
    vTitulo := vTitulo + ' - PLANO CONTAS: ' + edtDescricaoPlano.Text;
  end;

  if (edtCodigoCaixa.Text <> EmptyStr) then
  begin
    vCaixa  := edtCodigoCaixa.Text;
    vTitulo := vTitulo + ' - CAIXA: ' + edtNomeCaixa.Text;
  end;

//  if (edtCodigoCaixa.Text <> EmptyStr) then
//  begin
//    vBanco  := edtCodigoBanco.Text;
//    vTitulo := vTitulo + ' - BANCO: ' + edtNomeBanco.Text;
//  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;
end;

end.
