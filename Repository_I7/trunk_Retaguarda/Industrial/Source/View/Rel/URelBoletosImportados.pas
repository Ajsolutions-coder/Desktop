unit URelBoletosImportados;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls,
  JvCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  TFrmRelBoletosImportados = class(TFrmRelPadrao)
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCodigoConvenio: TJvComboEdit;
    edtDescricaoConvenio: TcxTextEdit;
    pnl1: TPanel;
    grpTipoData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    edtConvenio: TcxTextEdit;
    lbl3: TLabel;
    edtAgencia: TcxTextEdit;
    lbl4: TLabel;
    edtConta: TcxTextEdit;
    lbl5: TLabel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoConvenioButtonClick(Sender: TObject);
    procedure edtCodigoConvenioExit(Sender: TObject);
  private
    { Private declarations }
    procedure GerarRelatorio();
    procedure PreencherFiltros;
    procedure CarregarDadosConvenio();
  public
    { Public declarations }
  end;

var
  FrmRelBoletosImportados: TFrmRelBoletosImportados;
  vDataInicial, vDataFinal: TDate;
  vFiltro, vTipo, vStatus, vConfig: string;

implementation

{$R *.dfm}

uses UClassGlobal, UDMBoleto, UClassBoleto, UntPesquisar;

procedure TFrmRelBoletosImportados.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;
  PreencherFiltros;
  try
    if (vDataFinal < vDataInicial) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
    try
      //Gerar Relatório
      GerarRelatorio
    finally
      UClassBoleto.FecharQueryRelBoletoRetornoLidos
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelBoletosImportados.CarregarDadosConvenio;
var
  vBoletoConfig: TBoletoConfig;
begin
  if (edtCodigoConvenio.Text = EmptyStr) then
  begin
    edtDescricaoConvenio.Clear;
    edtConvenio.Clear;
    edtAgencia.Clear;
    edtConta.Clear;
    Exit;
  end;
  vBoletoConfig := UClassBoleto.RetornarDadosBoletoConfig(StrToInt(edtCodigoConvenio.Text));
  try
    edtDescricaoConvenio.Text := vBoletoConfig.BolBoletoBanco + ' - ' + vBoletoConfig.BolBoletoNomeBanco;
    edtConvenio.Text          := vBoletoConfig.BolBoletoConvenio;
    edtAgencia.Text           := vBoletoConfig.BolBoletoAgencia;
    edtConta.Text             := vBoletoConfig.BolBoletoConta;
    if (vBoletoConfig.BolBoletoConf = 0) then
    begin
      edtCodigoConvenio.Clear;
      edtDescricaoConvenio.Clear;
      edtConvenio.Clear;
      edtAgencia.Clear;
      edtConta.Clear;
      edtCodigoConvenio.SetFocus;
      raise Exception.Create('Convênio informado não existe.');
    end;
  finally
    FreeAndNil(vBoletoConfig);
  end;
end;

procedure TFrmRelBoletosImportados.edtCodigoConvenioButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassBoleto.RetornaQueryPesquisaConfig, 990, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Convênios';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoConvenio.Text := UClassBoleto.RetornaQueryPesquisaConfig.FieldByName('BOLC_ID').AsString;
        CarregarDadosConvenio;
        edtCodigoConvenio.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassBoleto.FecharQueryPesquisaConfig;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelBoletosImportados.edtCodigoConvenioExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConvenio;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelBoletosImportados.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmRelBoletosImportados.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := getNow;
  edtDataFinal.Date := getNow;
  tsConfRDPrint.TabVisible := False;
  cbbTipoData.SetFocus;
end;

procedure TFrmRelBoletosImportados.GerarRelatorio;
begin
  //Abrir Query

  UClassBoleto.AbrirQueryRelBoletoRetornoLidos(vTipo, vStatus, vConfig, edtDataInicial.Date ,edtDataFinal.Date);

  if (DMBoleto.fdqryRETORNO_BOLETOS_LIDOS.RecordCount > 0) then
  begin
    DMBoleto.frxrprtRETORNO_BOLETOS_LIDOS.variables['vTituloRelatorio'] := QuotedStr('Listagem Retorno Arquivo Boleto');
    DMBoleto.frxrprtRETORNO_BOLETOS_LIDOS.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMBoleto.frxrprtRETORNO_BOLETOS_LIDOS.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMBoleto.frxrprtRETORNO_BOLETOS_LIDOS.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
    DMBoleto.frxrprtRETORNO_BOLETOS_LIDOS.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                        '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                        '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
    if cbbTipoData.ItemIndex = 0 then
      DMBoleto.frxrprtRETORNO_BOLETOS_LIDOS.variables['vData'] := QuotedStr('P')
    else
    if cbbTipoData.ItemIndex = 1 then
      DMBoleto.frxrprtRETORNO_BOLETOS_LIDOS.variables['vData'] := QuotedStr('A')
    else
    if cbbTipoData.ItemIndex = 2 then
      DMBoleto.frxrprtRETORNO_BOLETOS_LIDOS.variables['vData'] := QuotedStr('B')
    else
    if cbbTipoData.ItemIndex = 3 then
      DMBoleto.frxrprtRETORNO_BOLETOS_LIDOS.variables['vData'] := QuotedStr('V');


    DMBoleto.frxrprtRETORNO_BOLETOS_LIDOS.ShowReport();
  end
  else
    MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);
end;

procedure TFrmRelBoletosImportados.PreencherFiltros;
begin
  vTipo   := EmptyStr;
  vStatus := EmptyStr;
  vConfig := EmptyStr;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  case (cbbTipoData.ItemIndex) of
    0: vTipo := 'P';
    1: vTipo := 'A';
    2: vTipo := 'B';
    3: vTipo := 'V';
  end;

  case (cbbStatus.ItemIndex) of
    0: vStatus := EmptyStr;     //PROCESSADOS
    1: vStatus := 'BX';     //BAIXADOS
    2: vStatus := 'DS';     //DESCONTADOS
    3: vStatus := 'RD';     //RETORNO DESCONTO
    4: vStatus := 'NN';     //NÃO PROCESSADOS
    5: vStatus := 'EC';     //ENTRADA CONFIRMADA
    6: vStatus := 'ER';     //ENTRADA REJEITADA
  end;

  if (edtCodigoConvenio.Text <> EmptyStr) then
    vConfig := edtCodigoConvenio.Text;
end;

end.
