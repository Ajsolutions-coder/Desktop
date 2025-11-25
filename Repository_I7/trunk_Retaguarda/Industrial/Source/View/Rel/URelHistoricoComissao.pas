unit URelHistoricoComissao;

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
  dxSkinXmas2008Blue, JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, cxTextEdit,
  JvExStdCtrls, JvCombobox, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmRelHistoricoComissao = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    pnl2: TPanel;
    grpPlanoContas: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    pnl3: TPanel;
    grpDataEmissao: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDataInicialEmissao: TJvDateEdit;
    edtDataFinalEmissao: TJvDateEdit;
    grpDataAgendamento: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicialAgendamento: TJvDateEdit;
    edtDataFinalAgendamento: TJvDateEdit;
    tsVendedor: TTabSheet;
    pnl4: TPanel;
    grpSelecao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtCodigoEscolha: TJvComboEdit;
    edtNomeEscolha: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    gridItensDBTableViewCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    dsSelecao: TDataSource;
    grpStatusVendedor: TGroupBox;
    cbbStatusVend: TJvComboBox;
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtDataInicialAgendamentoExit(Sender: TObject);
    procedure edtDataInicialEmissaoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
    procedure edtCodigoEscolhaExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosVendedorEscolha;
    procedure GerarRelatorio;

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteVendedor(pVendedor: integer): Boolean;

  public
    { Public declarations }
  end;

var
  frmRelHistoricoComissao: TfrmRelHistoricoComissao;
  vStatus, vTipo, vCodigo, vVendedor, vFiltro, vStatusVend: string;
  vDtInicialEmissao, vDtFinalEmissao, vDtInicialAgendamento, vDtFinalAgendamento: TDate;

implementation

uses
  UDMContaComissao, UClassContaComissao, UClassGlobal, UntPesquisar, UDMVendedor, UClassVendedor;

{$R *.dfm}

procedure TfrmRelHistoricoComissao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      UClassContaComissao.AbrirQueryRelatorio(vStatus, vTipo, vVendedor, vStatusVend, vDtInicialEmissao, vDtFinalEmissao, vDtInicialAgendamento, vDtFinalAgendamento);
      GerarRelatorio;
    finally
      DMContaComissao.fdqryREL_HISTORICO.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelHistoricoComissao.btnExcluirRegistroClick(Sender: TObject);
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

procedure TfrmRelHistoricoComissao.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if VerificaSeExisteVendedor(StrToIntDef(edtCodigoEscolha.Text, 0)) then
  begin
    edtCodigoEscolha.Clear;
    edtNomeEscolha.Clear;
  end
  else
  begin
    edtCodigoVendedor.Clear;
    edtNomeVendedor.Clear;
    InserirTabelaSelecao(StrToIntDef(edtCodigoEscolha.Text, 0), Trim(edtNomeEscolha.Text));
  end;
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmRelHistoricoComissao.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmRelHistoricoComissao.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  edtNomeVendedor.Clear;
  if (edtCodigoVendedor.Text = EmptyStr) then
    Exit;

  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelHistoricoComissao.CarregarDadosVendedorEscolha;
var
  vVendedor: TVendedor;
begin
  edtNomeEscolha.Clear;
  if (edtCodigoEscolha.Text = EmptyStr) then
    Exit;

  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoEscolha.Text));
  try
    edtNomeEscolha.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelHistoricoComissao.edtCodigoEscolhaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      edtCodigoEscolha.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelHistoricoComissao.edtCodigoEscolhaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedorEscolha;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelHistoricoComissao.edtCodigoVendedorButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelHistoricoComissao.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelHistoricoComissao.edtDataInicialAgendamentoExit(
  Sender: TObject);
begin
  inherited;
 if ((edtDataInicialAgendamento.Date > 0) and (edtDataFinalAgendamento.Date < edtDataInicialAgendamento.Date)) then
    edtDataFinalAgendamento.Date := edtDataInicialAgendamento.Date;
end;

procedure TfrmRelHistoricoComissao.edtDataInicialEmissaoExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicialEmissao.Date > 0) and (edtDataFinalEmissao.Date < edtDataInicialEmissao.Date)) then
    edtDataFinalEmissao.Date := edtDataInicialEmissao.Date;
end;

procedure TfrmRelHistoricoComissao.FecharTabelaSelecao;
begin
  fdmSelecao.Close;
end;

procedure TfrmRelHistoricoComissao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FecharTabelaSelecao;
end;

procedure TfrmRelHistoricoComissao.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsFiltros;
  // Abrir query seleção
  PreparaTabelaSelecao;
  cbbStatus.SetFocus;
end;

procedure TfrmRelHistoricoComissao.GerarRelatorio;
begin
  try
    DMContaComissao.frxREL_HISTORICO.variables['vTituloRelatorio'] := QuotedStr('Listagem de Boletos Emitidos');
    DMContaComissao.frxREL_HISTORICO.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMContaComissao.frxREL_HISTORICO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMContaComissao.frxREL_HISTORICO.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelHistoricoComissao.InserirTabelaSelecao(pCodigo: Integer;
  pDescricao: string);
begin
  fdmSelecao.Insert;
    fdqrySelecaoSEL_CODIGO.AsInteger := pCodigo;
    fdqrySelecaoSEL_NOME.AsString  := pDescricao;
  fdmSelecao.Post;
  fdmSelecao.Refresh;
  fdmSelecao.Last;
  edtCodigoEscolha.Clear;
  edtNomeEscolha.Clear;
end;

function TfrmRelHistoricoComissao.MontaSqlSelecao: string;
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
      vSql := vSql + '(tb_conta_comissao.ctc_vendedor = ' + fdqrySelecaoSEL_CODIGO.AsString + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmRelHistoricoComissao.PreencherFiltros;
begin
  vCodigo   := EmptyStr;
  vVendedor := EmptyStr;
  vFiltro   := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'P';
    3 : vStatus := 'C';
  end;

  case cbbStatusVend.ItemIndex of
    0 : vStatusVend := EmptyStr;
    1 : vStatusVend := 'A';
    2 : vStatusVend := 'I';
  end;

  case cbbTipo.ItemIndex of
    0 : vTipo := EmptyStr;
    1 : vTipo := 'D';
    2 : vTipo := 'C';
  end;

  vDtInicialEmissao := edtDataInicialEmissao.Date;
  vDtFinalEmissao   := edtDataFinalEmissao.Date;

  vDtInicialAgendamento := edtDataInicialAgendamento.Date;
  vDtFinalAgendamento   := edtDataFinalAgendamento.Date;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := 'Status: TODOS'
  else
    vFiltro := 'Status: ' + cbbStatus.Text;

  if cbbStatusVend.ItemIndex = 0 then
    vFiltro := vFiltro + 'Status Vend: TODOS'
  else
    vFiltro := vFiltro + 'Status Vend: ' + cbbStatusVend.Text;


  if ((edtDataInicialEmissao.Date > 0) and (edtDataFinalEmissao.Date > 0)) then
    vFiltro := vFiltro + ' \ Dt. Emissão: ' + edtDataInicialEmissao.Text + ' até ' + edtDataFinalEmissao.Text;

  if ((edtDataInicialAgendamento.Date > 0) and (edtDataFinalAgendamento.Date > 0)) then
    vFiltro := vFiltro + ' \ Dt. Prev. Acerto: ' + edtDataInicialAgendamento.Text + ' até ' + edtDataFinalAgendamento.Text;

  if cbbTipo.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Tipo: TODOS'
  else
    vFiltro := vFiltro + ' \ Tipo: ' + cbbTipo.Text;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vFiltro := vFiltro + ' \ Vendedor: ' + edtNomeVendedor.Text;
    vVendedor := ' and (tb_conta_comissao.ctc_vendedor = ' + edtCodigoVendedor.Text + ')';
    PreparaTabelaSelecao;
  end
  else
  begin
    if (fdmSelecao.RecordCount > 0) then
      vVendedor := MontaSqlSelecao
  end;
end;

procedure TfrmRelHistoricoComissao.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

function TfrmRelHistoricoComissao.VerificaSeExisteVendedor(
  pVendedor: integer): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_CODIGO', VarArrayOf([pVendedor]), []) then
  begin
    Result := True;
  end;
end;

end.
