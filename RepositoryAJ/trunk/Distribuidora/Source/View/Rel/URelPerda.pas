unit URelPerda;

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
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, JvToolEdit, JvExStdCtrls, JvCombobox,
  Vcl.Mask, JvExMask, cxTextEdit, System.DateUtils, dxSkinBasic,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmRelPerda = class(TFrmRelPadrao)
    pnlDadosPrincipais: TPanel;
    grpProduto: TGroupBox;
    Label5: TLabel;
    Label19: TLabel;
    edtDescricaoProduto: TcxTextEdit;
    edtCodigoProduto: TJvComboEdit;
    pnlTop: TPanel;
    grpStatus: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    cbbStatus: TJvComboBox;
    cbbTipo: TJvComboBox;
    grpDataEmissao: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoProdutoButtonClick(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosProduto;
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  FrmRelPerda: TFrmRelPerda;
  vDescricaoFiltros, vStatus, vTipo, vProduto: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassProduto, UntPesquisar, UDMProduto, UClassGlobal, UDMPerda,
  UClassPerda;

{ TFrmRelPadrao1 }

procedure TFrmRelPerda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    if (vDataFinal < vDataInicial) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
      end;
    try
      //Abrir Query Filtrando
      FiltrarQueryRelatorio(vStatus, vTipo, vProduto, edtDataInicial.Date, edtDataFinal.Date);

      //Gerar Relatório
      GerarRelatorio;
    finally
      UClassPerda.FecharQueryRelatorio;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPerda.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (edtCodigoProduto.Text = EmptyStr) then
  begin
    edtDescricaoProduto.Clear;
    Exit;
  end;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigoProduto.Text));
  try
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtCodigoProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmRelPerda.edtCodigoProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        edtDescricaoProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_DESCRICAO.AsString;
        CarregarDadosProduto;
      end
      else
        btnConfirmar.SetFocus;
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

procedure TFrmRelPerda.edtCodigoProdutoExit(Sender: TObject);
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

procedure TFrmRelPerda.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmRelPerda.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  tsConfRDPrint.TabVisible := False;

  // Criar Objeto para passar dados por parametro
  vStatus          := EmptyStr;
  vTipo            := EmptyStr;
  vProduto         := EmptyStr;

  vDataInicial  := 0;
  vDataFinal    := 0;

  cbbStatus.SetFocus;
end;

procedure TFrmRelPerda.GerarRelatorio;
begin

  DMPerda.frxrprtPERDA.variables['vTituloRelatorio'] := QuotedStr('Relatório Perda(Quebra/Uso Consumo');
  DMPerda.frxrprtPERDA.variables['vPeriodoFiltro']   := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
  DMPerda.frxrprtPERDA.variables['vDescFiltros']     := QuotedStr(vDescricaoFiltros);
  DMPerda.frxrprtPERDA.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMPerda.frxrprtPERDA.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
  DMPerda.frxrprtPERDA.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                        '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                        '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));

  DMPerda.frxrprtPERDA.ShowReport();
end;

procedure TFrmRelPerda.PreencherFiltros;
begin
  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
    3 : vStatus := 'F';
  end;
  case cbbTipo.ItemIndex of
    0 : vTipo := EmptyStr;
    1 : vTipo := 'Q';
    2 : vTipo := 'U';
  end;
  vProduto      := edtCodigoProduto.Text;
  vDataInicial  := edtDataInicial.Date;
  vDataFinal    := edtDataFinal.Date;

  vDescricaoFiltros := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vDescricaoFiltros := vDescricaoFiltros + 'Status: TODOS';
    1 : vDescricaoFiltros := vDescricaoFiltros + 'Status: ABERTO';
    2 : vDescricaoFiltros := vDescricaoFiltros + 'Status: CANCELADO';
    3 : vDescricaoFiltros := vDescricaoFiltros + 'Status: FATURADO';
  end;

  if (vDescricaoFiltros <> EmptyStr) then
    vDescricaoFiltros := vDescricaoFiltros + ' \ ';

  case cbbTipo.ItemIndex of
    0 : vDescricaoFiltros := vDescricaoFiltros + 'Tipo: TODOS';
    1 : vDescricaoFiltros := vDescricaoFiltros + 'Tipo: QUEBRA';
    2 : vDescricaoFiltros := vDescricaoFiltros + 'Tipo: USO CONSUMO';
  end;

end;

end.
