unit URelListagemProdutosVendidosHotel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, system.DateUtils,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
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
  dxSkinXmas2008Blue, cxTextEdit, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelListagemProdutosVendidosHotel = class(TFrmRelPadrao)
    pnl2: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl1: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure CarregarDadosGrupo;
  public
    { Public declarations }
  end;

var
  frmRelListagemProdutosVendidosHotel: TfrmRelListagemProdutosVendidosHotel;
  vStatus, vGrupo, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassGlobal, UDMHospedagem, UClassHospedagem, UntPesquisar, UDMProdGrupo, UClassProdGrupo;

{$R *.dfm}

procedure TfrmRelListagemProdutosVendidosHotel.btnConfirmarClick(Sender: TObject);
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
      UClassHospedagem.AbrirQueryRelProdutoVendido(vStatus, vGrupo, vDataInicial, vDataFinal);
      GerarRelatorio;
      //ImprimirRelatorio;
    finally
      DMHospedagem.fdqryREL_PROD_VENDIDOS.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelListagemProdutosVendidosHotel.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  edtDescricaoGrupo.Clear;
  if (edtCodigoGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtCodigoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmRelListagemProdutosVendidosHotel.edtCodigoGrupoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelListagemProdutosVendidosHotel.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelListagemProdutosVendidosHotel.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
end;

procedure TfrmRelListagemProdutosVendidosHotel.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
//  edtDataInicial.Date := StartOfTheMonth(getNow);
//  edtDataFinal.Date := EndOfTheMonth(getNow);

  vStatus   := EmptyStr;
  vGrupo    := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;

  cbbStatus.SetFocus;

  tsConfRDPrint.TabVisible := False;

  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
end;

procedure TfrmRelListagemProdutosVendidosHotel.GerarRelatorio;
begin
  try
    DMHospedagem.frxREL_PROD_VENDIDOS.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMHospedagem.frxREL_PROD_VENDIDOS.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMHospedagem.frxREL_PROD_VENDIDOS.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelListagemProdutosVendidosHotel.PreencherFiltros;
begin

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'O';
    2 : vStatus := 'F';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbStatus.Text;

  if (edtCodigoGrupo.Text <> EmptyStr) then
  begin
    vGrupo  := edtCodigoGrupo.Text;
    vFiltro := vFiltro + ' \ GRUPO: ' + edtDescricaoGrupo.Text;
  end;
end;

end.
