unit UManBorderoBoletoSelecionar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, JvToolEdit,
  cxTextEdit, Vcl.Mask, JvExMask, cxCheckBox, cxDBEdit, dxGDIPlusClasses,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, Vcl.Menus, cxButtons;

type
  TFrmManBorderoBoletoSelecionar = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl1: TLabel;
    btnFiltrar: TBitBtn;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    edtRazaoSocial: TcxTextEdit;
    edtCodigoCliente: TJvComboEdit;
    edtDocumento: TcxTextEdit;
    pnlRodape: TPanel;
    grpSelecionados: TGroupBox;
    lbl6: TLabel;
    lbl7: TLabel;
    lblQtCheque: TLabel;
    lblTotalCheques: TLabel;
    cxgrdBoleto: TcxGrid;
    cxgrdbtblvwBoletos: TcxGridDBTableView;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    lbl8: TLabel;
    edtRecebimento: TcxTextEdit;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDtDocInicial: TJvDateEdit;
    edtDtDocFinal: TJvDateEdit;
    cxgrdbclmnBoletosBOL_SELECIONADO: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_DT_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_SACADO_NOME: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_SACADO_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnBoletosREC_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_ID: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure cxgrdbclmnBoletosBOL_SELECIONADOPropertiesChange(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxgrdbtblvwBoletosDataControllerFilterChanged(Sender: TObject);
  private
    { Private declarations }
    procedure TotalizarSelecao();
    procedure CarregarDadosCliente();
  public
    { Public declarations }
  end;

var
  FrmManBorderoBoletoSelecionar: TFrmManBorderoBoletoSelecionar;
  vSqlPadrao: String;

implementation

{$R *.dfm}

uses UDMBorderoBoleto, UClassBorderoBoleto, UClassCliente, UClassGlobal,
  UntPesquisar, UDMCliente;

procedure TFrmManBorderoBoletoSelecionar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBorderoBoletoSelecionar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    if (DMBorderoBoleto.fdqrySEL_BOLETO.Active) then
      UClassBorderoBoleto.IncluirBorderoBoletoItem();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqrySEL_BOLETO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoBoletoSelecionar.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoBoleto.MarcarBoletos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqrySEL_BOLETO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoBoletoSelecionar.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoBoleto.MarcarBoletos('N');
    UClassBorderoBoleto.FecharQuerySelecionarBoletos;
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      raise Exception.Create('A Data de Vencimento Inicial não pode ser maior que a Data de Vencimento Final');
      edtVenctoInicial.SetFocus;
    end;
    UClassBorderoBoleto.FiltrarQuerySelecionarBoletos(DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsString,
                                                      edtCodigoCliente.Text,
                                                      edtRecebimento.Text,
                                                      edtDocumento.Text,
                                                      edtDtDocInicial.Date, edtDtDocFinal.Date,
                                                      edtVenctoInicial.Date, edtVenctoFinal.Date);
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqrySEL_BOLETO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoBoletoSelecionar.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoBoleto.MarcarBoletos('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqrySEL_BOLETO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoBoletoSelecionar.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        edtCodigoCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodigoCliente.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        edtCodigoCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodigoCliente.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManBorderoBoletoSelecionar.cxgrdbclmnBoletosBOL_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManBorderoBoletoSelecionar.cxgrdbtblvwBoletosDataControllerFilterChanged(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManBorderoBoletoSelecionar.edtCodigoClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa('C'), 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoBoletoSelecionar.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmManBorderoBoletoSelecionar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassBorderoBoleto.MarcarBoletos('N');
  // Fechar Query Selecionar Recebimentos
  UClassBorderoBoleto.FecharQuerySelecionarBoletos();
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Text := vSqlPadrao;
  cxgrdbtblvwBoletos.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TFrmManBorderoBoletoSelecionar.FormShow(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwBoletos.DataController.Filter.AutoDataSetFilter := True;
  // Abrir Query Selecionar Recebimentos
  vSqlPadrao := DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Text;
  UClassBorderoBoleto.AbrirQuerySelecionarBoletos(ParametroAbertura);
  UClassBorderoBoleto.MarcarBoletos('N');
  TotalizarSelecao;
  cxgrdBoleto.SetFocus;
end;

procedure TFrmManBorderoBoletoSelecionar.TotalizarSelecao;
var
  qtSelecionado: Integer;
  vlSelecionado: Real;
  reg: TBookmark;
begin
  if not(DMBorderoBoleto.fdqrySEL_BOLETO.Active) then
    Exit;
  // Atualizar dados rodapé
  qtSelecionado := 0;
  vlSelecionado := 0;
  try
    reg := DMBorderoBoleto.fdqrySEL_BOLETO.GetBookmark;
    DMBorderoBoleto.fdqrySEL_BOLETO.DisableControls;
    DMBorderoBoleto.fdqrySEL_BOLETO.First;
    while (not(DMBorderoBoleto.fdqrySEL_BOLETO.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMBorderoBoleto.fdqrySEL_BOLETOBOL_SELECIONADO.AsString = 'S') then
      begin
        inc(qtSelecionado);
          vlSelecionado := vlSelecionado + DMBorderoBoleto.fdqrySEL_BOLETOBOL_VALOR_DOCUMENTO.AsFloat;
      end;
      DMBorderoBoleto.fdqrySEL_BOLETO.Next;
    end;
  finally
    if (reg <> nil) and (DMBorderoBoleto.fdqrySEL_BOLETO.RecordCount > 0) then
    begin
      DMBorderoBoleto.fdqrySEL_BOLETO.GotoBookmark(reg);
      DMBorderoBoleto.fdqrySEL_BOLETO.FreeBookmark(reg);
    end;
    DMBorderoBoleto.fdqrySEL_BOLETO.EnableControls;
  end;
  // Atualizar Labels
  grpSelecionados.Caption := 'TOTAL SELECIONADOS - QUANTIDADE:  ' + IntToStr(qtSelecionado) + '     -     VALOR:   ' + FormatFloat('#,###,##0.00', vlSelecionado);
  lblQtCheque.Caption := IntToStr(qtSelecionado);
  lblTotalCheques.Caption := FormatFloat('#,###,##0.00', vlSelecionado);
end;

end.
