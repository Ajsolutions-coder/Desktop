unit URelTaxaEntrega;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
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
  cxTextEdit, JvToolEdit, Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox, System.DateUtils,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmRelTaxaEntrega = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpRelatorio: TGroupBox;
    cbbTipo: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpOrdem: TGroupBox;
    cbbOrdem: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl4: TPanel;
    GroupBox1: TGroupBox;
    edtCodigoColaborador: TJvComboEdit;
    edtNomeColaborador: TcxTextEdit;
    procedure edtCodigoColaboradorButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoColaboradorExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosEntregador;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelTaxaEntrega: TfrmRelTaxaEntrega;
  vTipo, vStatus, vOrdem, vEntregador, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UDMColaborador, UClassColaborador, UntPesquisar, UClassGlobal, UDMTaxaEntrega, UClassTaxaEntrega;

{$R *.dfm}


procedure TfrmRelTaxaEntrega.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros; //Preencho as variaveis necessarias
      UClassTaxaEntrega.AbrirQueryRelatorioTaxaEntrega(vStatus,
                                                       vOrdem,
                                                       vEntregador,
                                                       vDataInicial,
                                                       vDataFinal);
      if (DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);

    finally
      DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelTaxaEntrega.CarregarDadosEntregador;
var
  vColaborador : TColaborador;
begin
  edtNomeColaborador.Clear;
  if (edtCodigoColaborador.Text = EmptyStr) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(StrToIntDef(edtCodigoColaborador.Text, 0));
  edtNomeColaborador.Text := vColaborador.ColNome;
  if (vColaborador.ColId = 0) then
  begin
    edtCodigoColaborador.Clear;
    edtNomeColaborador.Clear;
    raise Exception.Create('Colaborador informado não existe.');
  end;
  if (vColaborador.ColStatus = 'I') then
  begin
    edtCodigoColaborador.Clear;
    edtNomeColaborador.Clear;
    raise Exception.Create('Colaborador INATIVO não pode ser informado.');
  end;
end;

procedure TfrmRelTaxaEntrega.edtCodigoColaboradorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoColaborador.Text := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosEntregador;
      end;
      edtCodigoColaborador.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelTaxaEntrega.edtCodigoColaboradorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEntregador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelTaxaEntrega.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);

  cbbTipo.SetFocus;

  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelTaxaEntrega.GerarRelatorio;
begin
  try
    if (vTipo = 'S') then
      DMTaxaEntrega.frxREL_TAXA_ENTREGA.variables['vTituloRelatorio'] := QuotedStr('Listagem Taxa Entrega Sintético')
    else
      DMTaxaEntrega.frxREL_TAXA_ENTREGA.variables['vTituloRelatorio'] := QuotedStr('Listagem Taxa Entrega Analítico');

    DMTaxaEntrega.frxREL_TAXA_ENTREGA.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMTaxaEntrega.frxREL_TAXA_ENTREGA.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMTaxaEntrega.frxREL_TAXA_ENTREGA.Variables['vQualOrdem']       := QuotedStr(vOrdem);
    DMTaxaEntrega.frxREL_TAXA_ENTREGA.Variables['vQualTipo']        := QuotedStr(vTipo);
    DMTaxaEntrega.frxREL_TAXA_ENTREGA.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelTaxaEntrega.PreencherFiltros;
begin
  case cbbTipo.ItemIndex of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'I';
    2 : vStatus := 'A';
    3 : vStatus := 'S';
    4 : vStatus := 'F';
  end;

  case cbbOrdem.ItemIndex of
    0 : vOrdem := 'B';
    1 : vOrdem := 'E';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vEntregador := edtCodigoColaborador.Text;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbStatus.Text;

  if (edtCodigoColaborador.Text <> EmptyStr) then
    vFiltro := vFiltro + ' \ Entregador: ' + edtNomeColaborador.Text;
end;

end.
