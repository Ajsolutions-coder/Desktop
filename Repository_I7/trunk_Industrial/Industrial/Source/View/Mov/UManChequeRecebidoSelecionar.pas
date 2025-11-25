unit UManChequeRecebidoSelecionar;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,

  cxEdit, Data.DB,
  Vcl.Mask, JvToolEdit, cxGridLevel,
  cxGridDBTableView, FireDAC.Comp.Client,
  cxGrid, cxTextEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxCheckBox, cxImageComboBox,
  cxContainer, Vcl.ImgList, JvExMask, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter;

type
  TFrmManChequeRecebidoSelecionar = class(TFrmManPadrao)
    cxgrdChequeRecebido: TcxGrid;
    cxgrdChequeRecebidoDBTableView1: TcxGridDBTableView;
    cxgrdChequeRecebidoLevel1: TcxGridLevel;
    pnlCabecalho: TPanel;
    Label6: TLabel;
    Label4: TLabel;
    btnFiltrar: TBitBtn;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    pnlRodape: TPanel;
    grpSelecionados: TGroupBox;
    Label13: TLabel;
    Label15: TLabel;
    lblQtCheque: TLabel;
    lblTotalCheques: TLabel;
    cxgrdChequeRecebidoDBTableView1CHR_SELECIONADO: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_ID: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_BANCO: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CHR_CLIENTE: TcxGridDBColumn;
    cxgrdChequeRecebidoDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    ilCheque: TImageList;
    Label1: TLabel;
    cxgrdChequeRecebidoDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    edtRazaoSocial: TcxTextEdit;
    Label18: TLabel;
    edtCodigoCliente: TJvComboEdit;
    edtNumeroCheque: TcxTextEdit;
    lbl1: TLabel;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    lblTotalPagar: TLabel;
    lblPagar: TLabel;
    lblValorFaltante: TLabel;
    lblFaltante: TLabel;
    procedure FormShow(Sender: TObject);
    procedure edtVenctoInicialExit(Sender: TObject);
    procedure cxgrdChequeRecebidoDBTableView1CHR_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxgrdChequeRecebidoDBTableView1DataControllerFilterChanged(
      Sender: TObject);
    procedure cxgrdChequeRecebidoDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    procedure TotalizarSelecao();
    procedure CarregarDadosCliente;
    procedure PreencherFiltros();
  public
    { Public declarations }
    vTransacao: TFDTransaction;         // Variavel que vai receber transação
                                      // que vai trabalhar com seleção de cheques
  end;

var
  FrmManChequeRecebidoSelecionar: TFrmManChequeRecebidoSelecionar;
  vSqlPadrao, vNumeroCheque: string;
  vDataInicial, vDataFinal: TDate;
   vCliente: Integer;

implementation

{$R *.dfm}

uses UDMChequeRecebido, UClassChequeRecebido, UClassGlobal, UDMCliente,
  UntPesquisar, UClassCliente;

{ TFrmManChequeRecebidoSelecionar }

procedure TFrmManChequeRecebidoSelecionar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManChequeRecebidoSelecionar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManChequeRecebidoSelecionar.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassChequeRecebido.MarcarChequesRecebidos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebidoSelecionar.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  PreencherFiltros;
  if ((vDataFinal = 0) And (vDataInicial = 0) And (vCliente = 0) and (vNumeroCheque = EmptyStr)) then
  begin
    MessageDlg('Informe ao menos um dos filtros.', mtWarning, [mbOK], 0);
    Exit;
  end;

  // Validar Data
  try
    if (vDataFinal < vDataInicial) then
    begin
      raise Exception.Create('A Data de Vencimento Inicial não pode ser maior que a Data de Vencimento Final');
      edtVenctoInicial.SetFocus;
    end;
    UClassChequeRecebido.MarcarChequesRecebidos('N');
    // filtra Cheques
    UClassChequeRecebido.FiltrarQuerySelecionarCheques(vTransacao, ParametroAbertura.pInteger01, ParametroAbertura.pInteger02, vCliente, vDataInicial, vDataFinal, vNumeroCheque);
    UClassChequeRecebido.MarcarChequesRecebidos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebidoSelecionar.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassChequeRecebido.MarcarChequesRecebidos('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebidoSelecionar.btnPesquisarClienteClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME.AsString;
      edtCodigoCliente.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManChequeRecebidoSelecionar.CarregarDadosCliente;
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
    edtRazaoSocial.Text         := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        edtCodigoCliente.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        edtRazaoSocial.Clear;
        raise Exception.Create('Cliente INATIVO não pode ser informado no Cheque.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManChequeRecebidoSelecionar.cxgrdChequeRecebidoDBTableView1CHR_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
//  if (DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_SELECIONADO.AsString = 'S') and (DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO.AsDateTime > getDate) then
//  begin
//    MessageDlg('Cheque informado possui data de vencimento maior que a data atual - VERIFIQUE', mtInformation, [mbOk], 0);
//  end;
  TotalizarSelecao;
end;

procedure TFrmManChequeRecebidoSelecionar.cxgrdChequeRecebidoDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdChequeRecebidoDBTableView1CHR_DT_VENCIMENTO.Index] < Date)then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManChequeRecebidoSelecionar.cxgrdChequeRecebidoDBTableView1DataControllerFilterChanged(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManChequeRecebidoSelecionar.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmManChequeRecebidoSelecionar.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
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
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebidoSelecionar.edtCodigoClienteKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoCliente.text = EmptyStr) then
    edtCodigoClienteButtonClick(self);
end;

procedure TFrmManChequeRecebidoSelecionar.edtVenctoInicialExit(Sender: TObject);
begin
  inherited;
  if (edtVenctoInicial.Date > edtVenctoFinal.Date) then
     edtVenctoFinal.Date  := edtVenctoInicial.Date;
end;

procedure TFrmManChequeRecebidoSelecionar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
  cxgrdChequeRecebidoDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TFrmManChequeRecebidoSelecionar.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click;
end;

procedure TFrmManChequeRecebidoSelecionar.FormShow(Sender: TObject);
begin
  inherited;
  cxgrdChequeRecebidoDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  vCliente := 0;
  vDataInicial := 0;
  vDataFinal := 0;
  vNumeroCheque := EmptyStr;

  lblPagar.Visible         := (ParametroAbertura.pCurrency01 > 0);
  lblTotalPagar.Visible    := (ParametroAbertura.pCurrency01 > 0);
  lblFaltante.Visible      := (ParametroAbertura.pCurrency01 > 0);
  lblValorFaltante.Visible := (ParametroAbertura.pCurrency01 > 0);
  lblTotalPagar.Caption := FormatFloat('#,###,##0.00', ParametroAbertura.pCurrency01);

  if (edtCodigoCliente.Text = EmptyStr) then
    edtCodigoCliente.SetFocus
  else
    edtVenctoInicial.SetFocus;
end;

procedure TFrmManChequeRecebidoSelecionar.PreencherFiltros;
begin
  // Preenche Cliente
  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := StrToInt(edtCodigoCliente.Text)
  else
    vCliente := 0;
  vNumeroCheque := Trim(edtNumeroCheque.Text);
  vDataInicial := edtVenctoInicial.Date;
  vDataFinal   := edtVenctoFinal.Date;
end;

procedure TFrmManChequeRecebidoSelecionar.TotalizarSelecao;
var
  qtChequeSelecionado: Integer;
  vlChequeSelecionado: Real;
  reg: TBookmark;
begin
  if not(DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Active) then
    Exit;
  // Atualizar dados rodapé
  qtChequeSelecionado := 0;
  vlChequeSelecionado := 0;
  reg := DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.GetBookmark;
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.DisableControls;
  try
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.First;
    while (not (DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_SELECIONADO.AsString = 'S') then
      begin
        inc(qtChequeSelecionado);
          vlChequeSelecionado := vlChequeSelecionado + DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat;
      end;
      DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Next;
    end;
  finally
    if (reg <> nil) and (DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
       DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.GotoBookmark(reg);
       DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.FreeBookmark(reg);
    end;
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.EnableControls;
  end;
  // Atualizar Labels
  grpSelecionados.Caption := 'TOTAL SELECIONADOS - QUANTIDADE:  ' + IntToStr(qtChequeSelecionado) + '     -     VALOR:   ' + FormatFloat('#,###,##0.00', vlChequeSelecionado);
  lblQtCheque.Caption := IntToStr(qtChequeSelecionado);
  lblTotalCheques.Caption := FormatFloat('#,###,##0.00', vlChequeSelecionado);

  if (ParametroAbertura.pCurrency01 > 0) then
    lblValorFaltante.Caption := FormatFloat('#,###,##0.00', (ParametroAbertura.pCurrency01 - vlChequeSelecionado));

end;

end.
