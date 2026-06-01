unit UFtrOrcamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, JvExStdCtrls, JvCombobox, cxTextEdit,
  Vcl.Mask, JvExMask, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons, dxSkinWXI, dxUIAClasses, dxBarBuiltInMenu, cxPC;

type
  TFrmFtrOrcamento = class(TFrmManPadrao)
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCodigoPedido: TGroupBox;
    edtCodigo: TcxTextEdit;
    pnl3: TPanel;
    grpProduto: TGroupBox;
    edtCodigoProduto: TJvComboEdit;
    edtNomeProduto: TcxTextEdit;
    grpStatusNFCe: TGroupBox;
    cbbStatusNFCe: TJvComboBox;
    tsRecebimentos: TTabSheet;
    grpSelecao: TGroupBox;
    Label1: TLabel;
    Label9: TLabel;
    edtCodigoEscolha: TJvComboEdit;
    edtNomeEscolha: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    dsSelecao: TDataSource;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    cbbData: TJvComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoProdutoButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCliente;
    procedure CarregarDadosProduto;
    procedure CarregarDadosFormaPagto();

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao, pCodNFe: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteRecebimento(pRecebimento: integer): Boolean;

  public
    { Public declarations }
  end;

var
  FrmFtrOrcamento: TFrmFtrOrcamento;
  vStatus, vCodigo, vCliente, vProduto, vStatusNFCe, vFormaRecebimento, vSelContato, vTipoData: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassCliente, UClassProduto, UClassGlobal, UntPesquisar, UDMProduto,
  UClassOrcamento, UMovDelivery, UClassFormaPagto, UDMFormaPagto;

{ TFrmFtrOrcamento }

procedure TFrmFtrOrcamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrOrcamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;

    if (FrmMovDelivery = nil) then
      UClassOrcamento.FiltrarQueryOrcamento(vStatus,
                                            vCodigo,
                                            vCliente,
                                            vProduto,
                                            vStatusNFCe,
                                            vFormaRecebimento,
                                            vTipoData,
                                            vDataInicial,
                                            vDataFinal)
    else
      UClassOrcamento.FiltrarQueryOrcamento(vStatus,
                                            vCodigo,
                                            vCliente,
                                            vProduto,
                                            vStatusNFCe,
                                            vFormaRecebimento,
                                            vTipoData,
                                            vDataInicial,
                                            vDataFinal,
                                            'D');

    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrOrcamento.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (fdmSelecao.RecordCount > 0) then
  begin
    if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      fdmSelecao.Delete;
      fdmSelecao.Refresh;
    end;
  end;
end;

procedure TFrmFtrOrcamento.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteRecebimento(StrToIntDef(edtCodigoEscolha.Text, 0)) then
  begin
    InserirTabelaSelecao(StrToIntDef(edtCodigoEscolha.Text, 0),
                         Trim(edtNomeEscolha.Text),
                         vSelContato);
    edtCodigoEscolha.Clear;
    edtNomeEscolha.Clear;
    vSelContato := EmptyStr;
  end;
  edtCodigoEscolha.SetFocus;
end;

procedure TFrmFtrOrcamento.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TFrmFtrOrcamento.CarregarDadosCliente;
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

procedure TFrmFtrOrcamento.CarregarDadosFormaPagto;
var
  vFormaPagto: TFormaPagto;
begin
  edtNomeEscolha.Clear;
  if (edtCodigoEscolha.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(StrToIntDef(edtCodigoEscolha.Text, 0));
  edtNomeEscolha.Text := vFormaPagto.FpgDescricao;

  if (vFormaPagto.FpgId = 0) then
  begin
    edtCodigoEscolha.Clear;
    edtNomeEscolha.Clear;
    raise Exception.Create('Forma de Pagamento informada não Existe');
  end;

  if (vFormaPagto.FpgStatus = 'I') then
  begin
    edtCodigoEscolha.Clear;
    edtNomeEscolha.Clear;
    raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada na Nota Fiscal.');
  end;
end;

procedure TFrmFtrOrcamento.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtNomeProduto.Clear;
  if (edtCodigoProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigoProduto.Text));
  try
    edtNomeProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtNomeProduto.Clear;
      edtCodigoProduto.Clear;
      edtCodigoProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmFtrOrcamento.edtCodigoClienteButtonClick(Sender: TObject);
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
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrOrcamento.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmFtrOrcamento.edtCodigoEscolhaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa('NFCE'), 640, 400);
    try
      //Mostro os campos necessários
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA.Visible := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ENTRADA.Visible := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_APLICAR_DESPESA.Visible := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_VALOR_DESPESA.Visible := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_VALOR_PEDIDO_DESPESA.Visible := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_FORMA_PAGTO_NFE.Visible := False;

      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsString;
        vSelContato := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_FORMA_PAGTO_NFE.AsString;
        CarregarDadosFormaPagto;
        if (edtCodigoEscolha.Text <> EmptyStr) then
          btnIncluirRegistroClick(Self);
      end
      else
         edtCodigoEscolha.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrOrcamento.edtCodigoProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtCodigoProduto.SetFocus;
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

procedure TFrmFtrOrcamento.edtCodigoProdutoExit(Sender: TObject);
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

procedure TFrmFtrOrcamento.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmFtrOrcamento.FecharTabelaSelecao;
begin
  //fdmSelecao.Close;
end;

procedure TFrmFtrOrcamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  //fdmSelecao.Close;
end;

procedure TFrmFtrOrcamento.FormShow(Sender: TObject);
begin
  inherited;
  if (FrmMovDelivery = nil) then
  begin
    tsRecebimentos.TabVisible := True;
    grpStatusNFCe.Enabled := True;
  end
  else
  begin
    tsRecebimentos.TabVisible := False;
    grpStatusNFCe.Enabled := False;
  end;
  PreparaTabelaSelecao;
  edtCodigo.SetFocus;
end;

procedure TFrmFtrOrcamento.InserirTabelaSelecao(pCodigo: Integer;
  pDescricao, pCodNFe: string);
begin
  fdmSelecao.Insert;
    fdqrySelecaoSEL_CODIGO.AsInteger := pCodigo;
    fdqrySelecaoSEL_NOME.AsString  := pDescricao;
    fdqrySelecaoSEL_CONTATO.AsString  := pCodNFe;
  fdmSelecao.Post;
  fdmSelecao.Refresh;
  fdmSelecao.Last;
  edtCodigoEscolha.Clear;
  edtNomeEscolha.Clear;
end;

function TFrmFtrOrcamento.MontaSqlSelecao: string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (fdmSelecao.RecordCount > 0) then
  begin
    fdmSelecao.First;
    vSql := 'and (';
    while not(fdmSelecao.Eof) do
    begin
      vSql := vSql + '(tb_orcamento_parcela.orcp_forma_pagto_nfe = ' + QuotedStr(FormatFloat('00', fdqrySelecaoSEL_CONTATO.AsInteger)) + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TFrmFtrOrcamento.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsRecebimentos') then
    edtCodigoEscolha.SetFocus;
end;

procedure TFrmFtrOrcamento.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vStatusNFCe      := EmptyStr;
  vCliente         := EmptyStr;
  vProduto         := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;
  vCodigo          := EmptyStr;
  vFormaRecebimento := EmptyStr;
  vTipoData        := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'D';
    2 : vStatus := 'F';
    3 : vStatus := 'I';
    4 : vStatus := 'C';
  end;

  case cbbData.ItemIndex of
    0 : vTipoData := 'E';
    1 : vTipoData := 'F';
    2 : vTipoData := 'N';
  end;

  case cbbStatusNFCe.ItemIndex of
    0 : vStatusNFCe := EmptyStr;
    1 : vStatusNFCe := 'T';
    2 : vStatusNFCe := 'E';
    3 : vStatusNFCe := 'D';
    4 : vStatusNFCe := 'P';
    5 : vStatusNFCe := 'C';
    6 : vStatusNFCe := 'N';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtCodigo.Text <> EmptyStr) then
    vCodigo := edtCodigo.Text;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := edtCodigoCliente.Text;

  if (edtCodigoProduto.Text <> EmptyStr) then
    vProduto := edtCodigoProduto.Text;

  //Pego os recebimentos
  if (fdmSelecao.RecordCount > 0) then
    vFormaRecebimento := MontaSqlSelecao;
end;

procedure TFrmFtrOrcamento.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

function TFrmFtrOrcamento.VerificaSeExisteRecebimento(
  pRecebimento: integer): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_CODIGO', VarArrayOf([pRecebimento]), []) then
  begin
    Result := True;
  end;
end;

end.
