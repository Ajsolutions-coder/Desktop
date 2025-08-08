unit URelContasReceber;

interface

uses
  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls,
  Vcl.ExtCtrls, JvCombobox,


  Vcl.Mask, JvToolEdit, System.DateUtils, JvExMask, JvExStdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmRelContasReceber = class(TFrmRelPadrao)
    chkDestacarRecAtrasados: TCheckBox;
    pnlFiltro1: TPanel;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    grpDataBase: TGroupBox;
    lbl5: TLabel;
    edtDataBase: TJvDateEdit;
    pnlFiltro2: TPanel;
    grpTipoData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpCliente: TGroupBox;
    edtNomeCliente: TEdit;
    edtCodigoCliente: TJvComboEdit;
    grpBoletos: TGroupBox;
    cbbListaBoletos: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpPagCartao: TGroupBox;
    cbbPgCartao: TJvComboBox;
    pnl1: TPanel;
    grp1: TGroupBox;
    edtDescricaoRegiao: TEdit;
    edtRegiao: TJvComboEdit;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDatainicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    grpQuebra: TGroupBox;
    cbbQuebra: TJvComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure cbbStatusChange(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtRegiaoExit(Sender: TObject);
    procedure cbbTipoRelatorioExit(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio;
    procedure GerarRelatorio;
    procedure PreencherFiltros;
    procedure CarregarDadosCliente;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosRegiao;
  public
    { Public declarations }
  end;

var
  FrmRelContasReceber: TFrmRelContasReceber;
  vLinha: Integer;
  vTipoData, vStatus, vSistema, vCliente, vBoletos, vQuebra, vCartao, vVendedor, vRegiao, vFiltro: string;
  vDataInicial, vDataFinal, vDataBase: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UClassRecebimento, UDMRecebimento, UClassCliente,
  UntPesquisar, UDMCliente, UClassRegiao;

procedure TFrmRelContasReceber.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataBase <= 0) then
      begin
        edtDataBase.SetFocus;
        raise Exception.Create('Data Base não informada - VERIFIQUE!!!');
      end;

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
//      ImprimirRelatorio;
    finally
      if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
        UClassRecebimento.FecharQueryRelContasReceberSintetico
      else
        UClassRecebimento.FecharQueryRelContasReceberAnalitico;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.CarregarDadosCliente;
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
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmRelContasReceber.CarregarDadosRegiao;
var
  vRegiao: TRegiao;
begin
  if (edtRegiao.Text = EmptyStr) Then
  begin
    edtDescricaoRegiao.Clear;
    Exit;
  end;
  vRegiao := UClassRegiao.RetornaDadosRegiao(StrToInt(edtRegiao.Text));
  try
    edtRegiao.Text := IntToStr(vRegiao.RegId);
    edtDescricaoRegiao.Text := vRegiao.RegDescricao;
  finally
    FreeAndNil(vRegiao);
  end;
end;

procedure TFrmRelContasReceber.CarregarDadosVendedor;
begin
end;

procedure TFrmRelContasReceber.cbbStatusChange(Sender: TObject);
begin
  inherited;
  if (cbbStatus.ItemIndex = 2) then
    grpBoletos.Enabled := False
  else
    grpBoletos.Enabled := True;
end;

procedure TFrmRelContasReceber.cbbTipoRelatorioExit(Sender: TObject);
var
  vOpcoes: TStrings;
begin
  inherited;
  try
    vOpcoes := TStringList.Create;
    if (cbbTipoRelatorio.ItemIndex = 0) then
    begin
      vOpcoes.Add('CLIENTE');
      vOpcoes.Add('VENDEDOR');
      vOpcoes.Add('REGIAO');
    end
    else
    begin
      vOpcoes.Add('CLIENTE');
      vOpcoes.Add('VENDEDOR');
      vOpcoes.Add('REGIAO');
      vOpcoes.Add('EMISSAO');
      vOpcoes.Add('VENCIMENTO');
//      vOpcoes.Add('NOTA FISCAL');
    end;
    cbbQuebra.Items.Clear;
    cbbQuebra.Items.AddStrings(vOpcoes);
    cbbQuebra.ItemIndex := 0;
  finally
    FreeAndNil(vOpcoes);
  end;
end;

procedure TFrmRelContasReceber.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa('C'), 800, 600);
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

procedure TFrmRelContasReceber.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  CarregarDadosCliente;
end;

procedure TFrmRelContasReceber.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.edtRegiaoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegiao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
end;

procedure TFrmRelContasReceber.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);

  cbbTipoRelatorio.SetFocus;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
  cbbQuebra.ItemIndex := 0;
end;

procedure TFrmRelContasReceber.GerarRelatorio;
begin
  try
    //Abrir Query Filtrando
    if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
    begin
      UClassRecebimento.AbrirQueryRelContasReceberSintetico(vStatus,
                                                            vSistema,
                                                            vCliente,
                                                            vTipoData,
                                                            vBoletos,
                                                            vCartao,
                                                            vQuebra,
                                                            vVendedor,
                                                            vRegiao,
                                                            vDataBase,
                                                            vDataInicial,
                                                            vDataFinal);
      if (DMRecebimento.fdqryRel_Contas_Receber_Sintetico.RecordCount > 0) then
      begin
        if (vQuebra = 'CLIENTE') then
        begin
          DMRecebimento.frxrprtRel_Contas_Receber_Sintetico.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Sintético');
          DMRecebimento.frxrprtRel_Contas_Receber_Sintetico.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
          DMRecebimento.frxrprtRel_Contas_Receber_Sintetico.ShowReport();
        end
        else
        begin
          if (vQuebra <> EmptyStr) then
            DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Sintético por ' + vQuebra)
          else
            DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Sintético');
          DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
          DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.variables['vQuebra']          := QuotedStr(vQuebra);
          DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.ShowReport();
        end;
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    end
    else
    begin
      UClassRecebimento.AbrirQueryRelContasReceberAnalitico(vStatus,
                                                            vSistema,
                                                            vCliente,
                                                            vTipoData,
                                                            vBoletos,
                                                            vCartao,
                                                            vQuebra,
                                                            vVendedor,
                                                            vRegiao,
                                                            vDataBase,
                                                            vDataInicial,
                                                            vDataFinal);
      if (DMRecebimento.fdqryRel_Contas_Receber_Analitico.RecordCount > 0) then
      begin
        if (vQuebra = 'CLIENTE') then
        begin
          DMRecebimento.frxrprtRel_Contas_Receber_Analitico.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Analítico');
          DMRecebimento.frxrprtRel_Contas_Receber_Analitico.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
          DMRecebimento.frxrprtRel_Contas_Receber_Analitico.ShowReport();
        end
        else
        begin
          if (vQuebra <> EmptyStr) then
            DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Analítico por ' + vQuebra)
          else
            DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Analítico');
          DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
          DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.variables['vQuebra']          := QuotedStr(vQuebra);
          DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.ShowReport();
        end;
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

procedure TFrmRelContasReceber.ImprimirRelatorio;
begin

end;

procedure TFrmRelContasReceber.PreencherFiltros;
begin
  vStatus   := EmptyStr;
  vSistema  := EmptyStr;
  vTipoData := EmptyStr;
  vCliente  := EmptyStr;
  vBoletos  := EmptyStr;
  vQuebra   := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;
  vDataBase    := 0;

  case cbbTipoData.ItemIndex of
    0 : vTipoData := 'E';
    1 : vTipoData := 'V';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'B';
    3 : vStatus := 'BL';
    4 : vStatus := 'PC';
  end;

  case cbbSistema.ItemIndex of
    0 : vSistema := EmptyStr;
    1 : vSistema := 'S';
    2 : vSistema := 'N';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
  vDataBase    := edtDataBase.Date;

  if (vDataBase < getDate) then
    vFiltro := 'Data Base: ' + edtDataBase.Text + ' ';

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
  vFiltro := vFiltro + ' - Status: ' + cbbStatus.Text;

  if (vSistema <> EmptyStr) then
    vFiltro := vFiltro + ' - Sistema: ' + cbbSistema.Text;

  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente   := edtCodigoCliente.Text;
    vFiltro := vFiltro + ' - Cliente: ' + edtNomeCliente.Text;
  end
  else
    vCliente := EmptyStr;

  vVendedor := EmptyStr;

  if (edtRegiao.Text <> EmptyStr) then
  begin
    vRegiao   := edtRegiao.Text;
    vFiltro := vFiltro + ' - Regiao: ' + edtDescricaoRegiao.Text;
  end
  else
    vRegiao := EmptyStr;

  case cbbListaBoletos.ItemIndex of
    0 : vBoletos := 'T';
    1 : vBoletos := 'S';
    2 : vBoletos := 'N';
  end;

  case cbbPgCartao.ItemIndex of
    0 : vCartao := 'N';
    1 : vCartao := 'S';
  end;

  case cbbQuebra.ItemIndex of
    0 : vQuebra := 'CLIENTE';
    1 : vQuebra := 'VENDEDOR';
    2 : vQuebra := 'REGIAO';
    3 : vQuebra := 'EMISSAO';
    4 : vQuebra := 'VENCIMENTO';
    5 : vQuebra := 'NOTA FISCAL';
  end;

end;

end.
