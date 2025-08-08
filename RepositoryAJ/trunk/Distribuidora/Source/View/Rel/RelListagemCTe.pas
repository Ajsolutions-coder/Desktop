unit RelListagemCTe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, System.DateUtils, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxContainer, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmRelListagemCTe = class(TFrmRelPadrao)
    pnl5: TPanel;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    pnl2: TPanel;
    grpSelecao: TGroupBox;
    lbl81: TLabel;
    lbl91: TLabel;
    lbl101: TLabel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnItensDBTableViewCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableViewCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    edtDescricaoNatOp1: TcxTextEdit;
    edtCFOP1: TcxTextEdit;
    edtNaturezaOp1: TJvComboEdit;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    dsSelecao: TDataSource;
    grpCliente: TGroupBox;
    edtCodigoTransportador: TJvComboEdit;
    edtNomeTransportador: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure edtNaturezaOp1ButtonClick(Sender: TObject);
    procedure edtNaturezaOp1Exit(Sender: TObject);
    procedure edtCodigoTransportadorButtonClick(Sender: TObject);
    procedure edtCodigoTransportadorExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;

    procedure CarregarDadosNatOper;
    procedure CarregarDadosTransportador;

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCFOP, pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteCFOP(pCFOP: string): Boolean;

  public
    { Public declarations }
  end;

var
  frmRelListagemCTe: TfrmRelListagemCTe;
  vFiltro, vTransportador: string;
  vEmissaoInicial, vEmissaoFinal: TDate;

implementation

uses
  UClassGlobal, UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UntPesquisar, UClassNaturezaOperacao, UClassTransportador;

{$R *.dfm}

procedure TfrmRelListagemCTe.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;

      if (vEmissaoInicial <= 0) then
      begin
        pgcManutencao.ActivePage := tsFiltros;
        edtEmissaoFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vEmissaoInicial > vEmissaoFinal) then
      begin
        pgcManutencao.ActivePage := tsFiltros;
        edtEmissaoFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      UClassNotaFiscalEmitida.AbrirQueryRelatorioCTe(vEmissaoInicial, vEmissaoFinal, MontaSqlSelecao, vTransportador);

      if (DMNotaFiscalEmitida.fdqryRel_NF_Frete.RecordCount > 0)  then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.  ', mtInformation, [mbOk], 0);
    finally
      DMNotaFiscalEmitida.fdqryRel_NF_Frete.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelListagemCTe.btnExcluirRegistroClick(Sender: TObject);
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

procedure TfrmRelListagemCTe.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;

  if (edtCFOP1.Text = EmptyStr) then
    Exit;

  if not VerificaSeExisteCFOP(edtCFOP1.Text) then
  begin
    InserirTabelaSelecao(edtCFOP1.Text, edtDescricaoNatOp1.Text);
    edtCFOP1.Clear;
    edtDescricaoNatOp1.Clear;
    edtNaturezaOp1.Clear;
  end;
  edtNaturezaOp1.SetFocus;
end;

procedure TfrmRelListagemCTe.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtNaturezaOp1.SetFocus;
end;

procedure TfrmRelListagemCTe.CarregarDadosNatOper;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  edtCFOP1.Text := EmptyStr;
  edtDescricaoNatOp1.Text := EmptyStr;
  if (edtNaturezaOp1.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtNaturezaOp1.Text));
  edtCFOP1.Text := vNaturezaOperacao.NopCfop;
  edtDescricaoNatOp1.Text := vNaturezaOperacao.NopDescricaoNF;
  if (vNaturezaOperacao.NopId = 0) then
  begin
    edtNaturezaOp1.Clear;
    edtNaturezaOp1.SetFocus;
    raise Exception.Create('Natureza de operação informada não Existe');
  end;
  if (vNaturezaOperacao.NopEmitirReceber <> 'E') then
  begin
    edtNaturezaOp1.Clear;
    edtCFOP1.Clear;
    edtDescricaoNatOp1.Clear;
    edtNaturezaOp1.SetFocus;
    raise Exception.Create('Natureza de operação informada deve ser de RECEBIMENTO');
  end;
end;

procedure TfrmRelListagemCTe.CarregarDadosTransportador;
var
  vTransp: TTransportador;
begin
  if (edtCodigoTransportador.Text = EmptyStr) then
  begin
    edtNomeTransportador.Clear;
    Exit;
  end;
  vTransp := UClassTransportador.RetornarDadosTransportador(StrToInt(edtCodigoTransportador.Text));
  try
    edtNomeTransportador.Text := vTransp.TranspRSocialNome;
    if (vTransp.TranspId = 0) then
    begin
      edtCodigoTransportador.Clear;
      edtNomeTransportador.Clear;
      edtCodigoTransportador.SetFocus;
      raise Exception.Create('Transportador informado não existe.');
    end;
  finally
    FreeAndNil(vTransp);
  end;
end;

procedure TfrmRelListagemCTe.edtCodigoTransportadorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoTransportador.Text := UClassTransportador.RetornaQueryPesquisa.FieldByName('transp_id').AsString;
        CarregarDadosTransportador;
      end;
    finally
      FrmPesquisar.Release;
      UClassTransportador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelListagemCTe.edtCodigoTransportadorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTransportador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmRelListagemCTe.edtNaturezaOp1ButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'),965, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNaturezaOp1.Text := UClassNaturezaOperacao.RetornarQueryPesquisa('E').FieldByName('nop_id').AsString;
        CarregarDadosNatOper;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelListagemCTe.edtNaturezaOp1Exit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOper;
    if (Trim(edtNaturezaOp1.Text) <> EmptyStr) then
      btnIncluirRegistro.Click;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelListagemCTe.FecharTabelaSelecao;
begin

end;

procedure TfrmRelListagemCTe.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtEmissaoInicial.Date := StartOfTheMonth(getNow);
  edtEmissaoFinal.Date := EndOfTheMonth(getNow);
  //Prepara selecao
  PreparaTabelaSelecao;
  pgcManutencao.ActivePage := tsFiltros;
  edtEmissaoInicial.SetFocus;
end;

procedure TfrmRelListagemCTe.GerarRelatorio;
begin
  try
    DMNotaFiscalEmitida.frxrREL_NF_FRETE.variables['vTituloRelatorio'] := QuotedStr('Listagem de CT-e');
    DMNotaFiscalEmitida.frxrREL_NF_FRETE.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMNotaFiscalEmitida.frxrREL_NF_FRETE.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);

    DMNotaFiscalEmitida.frxrREL_NF_FRETE.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelListagemCTe.InserirTabelaSelecao(pCFOP, pDescricao: string);
begin
  fdmSelecao.Insert;
    fdqrySelecaoSEL_CODIGO.AsString := pCFOP;
    fdqrySelecaoSEL_NOME.AsString  := pDescricao;
  fdmSelecao.Post;
  fdmSelecao.Refresh;
  fdmSelecao.Last;
end;

function TfrmRelListagemCTe.MontaSqlSelecao: string;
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
      vSql := vSql + '(tb_natureza_operacao.nop_cfop = ' + QuotedStr(fdqrySelecaoSEL_CODIGO.AsString) + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmRelListagemCTe.PreencherFiltros;
begin
  vEmissaoInicial  := edtEmissaoInicial.Date;
  vEmissaoFinal    := edtEmissaoFinal.Date;

  vFiltro := 'Período: ' + edtEmissaoInicial.Text + ' até ' + edtEmissaoFinal.Text;

  if (edtCodigoTransportador.Text <> EmptyStr) then
  begin
    vTransportador   := edtCodigoTransportador.Text;
    vFiltro := vFiltro +
               ' \ Transportador: ' +
               edtCodigoTransportador.Text +
               ' - ' +
               edtNomeTransportador.Text;
  end
  else
    vTransportador := EmptyStr;
end;

procedure TfrmRelListagemCTe.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

function TfrmRelListagemCTe.VerificaSeExisteCFOP(pCFOP: string): Boolean;
begin
  Result := False;

  if (pCFOP = EmptyStr) then
    Exit;

  If fdmSelecao.Locate('SEL_CODIGO', pCFOP, []) then
  begin
    Result := True;
  end;
end;

end.
