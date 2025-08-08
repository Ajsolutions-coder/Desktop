unit URelOcorrenciaPecas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, JvToolEdit, Vcl.StdCtrls, cxTextEdit, Vcl.Mask, JvExMask,
  JvExStdCtrls, JvCombobox, RDprint, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmRelOcorrenciaPecas = class(TFrmRelPadrao)
    pnlTopo: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure GerarRelatorio();
    procedure CarregarDadosCliente();

  public
    { Public declarations }
  end;

var
  frmRelOcorrenciaPecas: TfrmRelOcorrenciaPecas;
  vStatus, vCliente, vDescFiltro: string;
  vDataInicial, vDataFinal: TDate;


implementation

uses
  UClassCliente, UntPesquisar, UClassGlobal, UDMCliente;

{$R *.dfm}

procedure TfrmRelOcorrenciaPecas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
  //Preencher as variaveis
  PreencherFiltros;
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;

    try
      //Gerar Relatório
      //Abrir Query Filtrando
      UClassCliente.AbrirQueryRelOcorrenciaPecas(vDataInicial, vDataFinal, vStatus, vCliente);
      if (DMCliente.fdqryLISTA_PECA_CLIENTE.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);
    finally
      DMCliente.fdqryLISTA_PECA_CLIENTE.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelOcorrenciaPecas.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (edtCodigoCliente.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelOcorrenciaPecas.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelOcorrenciaPecas.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmRelOcorrenciaPecas.GerarRelatorio;
begin
  try
    if (DMCliente.fdqryLISTA_PECA_CLIENTE.RecordCount > 0) then
    begin

      if (edtDataFinal.Date > 0) then
      begin
        vDataInicial := edtDataInicial.Date;
        vDataFinal   := edtDataFinal.Date;
        DMCliente.frxREL_OCORRENCIA_PECA.variables['vDescPeriodo'] := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
      end;

      DMCliente.frxREL_OCORRENCIA_PECA.variables['vDescFiltros'] := QuotedStr(vDescFiltro);
      DMCliente.frxREL_OCORRENCIA_PECA.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                    TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                    TGlobal.GetInstance.CidNome     + ' - ' +
                                                                    TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                    TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                    TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
      DMCliente.frxREL_OCORRENCIA_PECA.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressão: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelOcorrenciaPecas.PreencherFiltros;
begin
  vCliente     := EmptyStr;
  vStatus      := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;

  case cbbStatus.ItemIndex of
    0 : begin vStatus := EmptyStr; end;
    1 : begin vStatus := 'I'; end;
    2 : begin vStatus := 'A'; end;
  end;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := edtCodigoCliente.Text;

  vDescFiltro := 'Status: ' + cbbStatus.Text;
end;

end.
