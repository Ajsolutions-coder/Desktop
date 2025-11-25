unit URelCupomFiscal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, JvToolEdit, Vcl.Mask,
  JvExMask, JvExStdCtrls, JvCombobox, System.DateUtils, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelCupomFiscal = class(TFrmRelPadrao)
    pnlDiveros: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnlECF: TPanel;
    grpECF: TGroupBox;
    edtCodigoECF: TJvComboEdit;
    edtDescricaoECF: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    grpCOO: TGroupBox;
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    edtCOO: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoECFButtonClick(Sender: TObject);
    procedure edtCodigoECFExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure CarregarDadosCliente;
    procedure CarregarDadosECF;

  public
    { Public declarations }
  end;

var
  frmRelCupomFiscal: TfrmRelCupomFiscal;
  vTipo, vStatus, vCOO, vFiltro, vCliente, vECF: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UDMCupomFiscal, UClassCupomFiscal, UntPesquisar, UClassECF,
  UDMECF, UClassCliente, UDMCliente;

{ TfrmRelCupomFiscal }

procedure TfrmRelCupomFiscal.btnConfirmarClick(Sender: TObject);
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
      UClassCupomFiscal.AbrirQueryRelCupomFiscal(vTipo, vStatus, vCOO, vCliente, vECF, vDataInicial, vDataFinal);
      GerarRelatorio;
    finally
      UClassCupomFiscal.FecharQueryRelCupomFiscal;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCupomFiscal.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodigoCliente.Clear;
      edtNomeCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelCupomFiscal.CarregarDadosECF;
var
  vECF: TECF;
begin
  if (edtCodigoECF.Text = EmptyStr) then
  begin
    edtDescricaoECF.Clear;
    Exit;
  end;
  vECF := UClassECF.RetornarDadosECF(StrToInt(edtCodigoECF.Text));
  try
    if (vECF.ECFId = 0) then
    begin
      edtCodigoECF.Clear;
      edtDescricaoECF.Clear;
      raise Exception.Create('ECF informada não existe.');
    end;
    edtDescricaoECF.Text  := vECF.ECFNumeroSerie + ' - ' + vECF.ECFDescricao;
  finally
    FreeAndNil(vECF);
  end;
end;

procedure TfrmRelCupomFiscal.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
        edtCodigoCliente.SetFocus;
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

procedure TfrmRelCupomFiscal.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmRelCupomFiscal.edtCodigoECFButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassECF.RetornaQueryPesquisa, 810, 500);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'ECF';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoECF.Text := DMECF.fdqryPESQUISA_ECFECF_ID.AsString;
      CarregarDadosECF;
      edtCodigoECF.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelCupomFiscal.edtCodigoECFExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosECF;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelCupomFiscal.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipo.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelCupomFiscal.GerarRelatorio;
begin
  try
    if (vTipo = 'S') then
    begin
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.variables['vTituloRelatorio'] := QuotedStr('Listagem de Cupom Fiscal');
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMCupomFiscal.frxrprtREL_CUPOM_SINTETICO.ShowReport();
    end
    else
    begin


      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.variables['vTituloRelatorio'] := QuotedStr('Listagem de Cupom Fiscal');
      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                             '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                             '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMCupomFiscal.frxrprtREL_CUPOM_ANALITICO.ShowReport();
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelCupomFiscal.PreencherFiltros;
begin
  vStatus      := EmptyStr;
  vTipo        := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;
  vCliente     := EmptyStr;
  vECF         := EmptyStr;
  vCOO         := EmptyStr;

  case cbbTipo.ItemIndex of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'F';
    2 : vStatus := 'C';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vCliente     := edtCodigoCliente.Text;
  vECF         := edtCodigoECF.Text;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbStatus.Text;

  if (edtCOO.Text <> EmptyStr) then
    vCOO := TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(StrToIntDef(edtCOO.Text, 0)), '0', 6);

  if (edtCodigoCliente.Text <> EmptyStr) then
    vFiltro := vFiltro + ' \ Cliente: ' + edtNomeCliente.Text;

  if (edtCodigoECF.Text <> EmptyStr) then
    vFiltro := vFiltro + ' \ ECF: ' + edtDescricaoECF.Text;
end;

end.
