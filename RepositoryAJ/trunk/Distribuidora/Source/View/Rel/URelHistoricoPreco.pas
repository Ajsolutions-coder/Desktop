unit URelHistoricoPreco;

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
  dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxTextEdit, JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmRelHistoricoPreco = class(TFrmRelPadrao)
    pnlProdutos: TPanel;
    pnlData: TPanel;
    grpPeriodo: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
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
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
    procedure edtCodigoEscolhaExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure CarregarDadosProduto();

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteProduto(pProduto: integer): Boolean;

  public
    { Public declarations }
  end;

var
  frmRelHistoricoPreco: TfrmRelHistoricoPreco;
  vProduto, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassAuditoria, UDMAuditoria, UClassGlobal, UDMProduto, UFrmPesquisarProduto, UClassProduto;

{$R *.dfm}

{ TfrmRelHistoricoPreco }

procedure TfrmRelHistoricoPreco.btnConfirmarClick(Sender: TObject);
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
      UClassAuditoria.AbrirQueryRelHistoricoPreco(vProduto,
                                                  vDataInicial,
                                                  vDataFinal);
      GerarRelatorio;
    finally
      DMAuditoria.fdqryREL_AUDI_HIST_PRECO.Close;;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelHistoricoPreco.btnExcluirRegistroClick(Sender: TObject);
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

procedure TfrmRelHistoricoPreco.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteProduto(StrToIntDef(edtCodigoEscolha.Text, 0)) then
  begin
    InserirTabelaSelecao(StrToIntDef(edtCodigoEscolha.Text, 0), Trim(edtNomeEscolha.Text));
    edtCodigoEscolha.Clear;
    edtNomeEscolha.Clear;
  end;
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmRelHistoricoPreco.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmRelHistoricoPreco.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (edtCodigoEscolha.Text = EmptyStr) then
  begin
    edtNomeEscolha.Clear;
    Exit;
  end;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigoEscolha.Text));
  try
    edtCodigoEscolha.Text := IntToStr(vProduto.PrdID);
    edtNomeEscolha.Text := vProduto.PrdDescricao;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmRelHistoricoPreco.edtCodigoEscolhaButtonClick(Sender: TObject);
begin
  inherited;
  // Tirei Try Except para não disparar erro ao lançar manualmente item da nota  ass: Diego
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsString;
        CarregarDadosProduto;
        edtCodigoEscolha.SetFocus;
      end
      else
        edtCodigoEscolha.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelHistoricoPreco.edtCodigoEscolhaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
    if (Trim(edtCodigoEscolha.Text) <> EmptyStr) then
      btnIncluirRegistro.Click;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelHistoricoPreco.FecharTabelaSelecao;
begin

end;

procedure TfrmRelHistoricoPreco.FormShow(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  edtDataInicial.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelHistoricoPreco.GerarRelatorio;
begin
  try
    DMAuditoria.frxREL_AUDI_HIST_PRECO.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMAuditoria.frxREL_AUDI_HIST_PRECO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMAuditoria.frxREL_AUDI_HIST_PRECO.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelHistoricoPreco.InserirTabelaSelecao(pCodigo: Integer;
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

function TfrmRelHistoricoPreco.MontaSqlSelecao: string;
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
      vSql := vSql + '(tb_auditoria.aud_id_registro = ' + fdqrySelecaoSEL_CODIGO.AsString + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmRelHistoricoPreco.PreencherFiltros;
begin
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  //Pego os produtos
  if (fdmSelecao.RecordCount > 0) then
    vProduto := MontaSqlSelecao;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
end;

procedure TfrmRelHistoricoPreco.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

function TfrmRelHistoricoPreco.VerificaSeExisteProduto(
  pProduto: integer): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_CODIGO', VarArrayOf([pProduto]), []) then
  begin
    Result := True;
  end;
end;

end.
