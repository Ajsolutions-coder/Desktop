unit URelCancelPreVenda;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations;

type
  TfrmRelCancelPreVenda = class(TFrmRelPadrao)
    pnlProdutos: TPanel;
    pnlData: TPanel;
    grpPeriodo: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpSelecao: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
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
    Label7: TLabel;
    cbbNomeEscolha: TcxLookupComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteProduto(pDescricao: string): Boolean;

  public
    { Public declarations }
  end;

var
  frmRelCancelPreVenda: TfrmRelCancelPreVenda;
  vSql, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassAuditoria, UDMAuditoria, UClassGlobal, UDMPermissoesECF, UClassPermissoesECF;

{$R *.dfm}

{ TfrmRelCancelPreVenda }

procedure TfrmRelCancelPreVenda.btnConfirmarClick(Sender: TObject);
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
      UClassAuditoria.AbrirQueryRelCancelPreVenda(vSql,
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

procedure TfrmRelCancelPreVenda.btnExcluirRegistroClick(Sender: TObject);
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

procedure TfrmRelCancelPreVenda.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteProduto(Trim(cbbNomeEscolha.Text)) then
  begin
    InserirTabelaSelecao(0, Trim(cbbNomeEscolha.Text));
    cbbNomeEscolha.Clear;
  end;
  cbbNomeEscolha.SetFocus;
end;

procedure TfrmRelCancelPreVenda.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  cbbNomeEscolha.SetFocus;
end;

procedure TfrmRelCancelPreVenda.FecharTabelaSelecao;
begin

end;

procedure TfrmRelCancelPreVenda.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassPermissoesECF.FecharQueryLista;
end;

procedure TfrmRelCancelPreVenda.FormShow(Sender: TObject);
begin
  inherited;
  UClassPermissoesECF.AbrirQueryLista;
  PreparaTabelaSelecao;
  edtDataInicial.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelCancelPreVenda.GerarRelatorio;
begin
  try
    DMAuditoria.frxRelVendaCancelada.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMAuditoria.frxRelVendaCancelada.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMAuditoria.frxRelVendaCancelada.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelCancelPreVenda.InserirTabelaSelecao(pCodigo: Integer;
  pDescricao: string);
begin
  fdmSelecao.Insert;
    fdqrySelecaoSEL_CODIGO.AsInteger := pCodigo;
    fdqrySelecaoSEL_NOME.AsString  := pDescricao;
  fdmSelecao.Post;
  fdmSelecao.Refresh;
  fdmSelecao.Last;
  cbbNomeEscolha.Clear;
end;

function TfrmRelCancelPreVenda.MontaSqlSelecao: string;
begin
  vSql := EmptyStr;
  if (fdmSelecao.RecordCount > 0) then
  begin
    fdmSelecao.First;
    vSql := 'and (';
    while not(fdmSelecao.Eof) do
    begin
      vSql := vSql + '(tb_orcamento.orc_usu_cancelou = ' + QuotedStr(fdqrySelecaoSEL_NOME.AsString) + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmRelCancelPreVenda.PreencherFiltros;
begin
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  //Pego os produtos
  if (fdmSelecao.RecordCount > 0) then
    vSql := MontaSqlSelecao;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
end;

procedure TfrmRelCancelPreVenda.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

function TfrmRelCancelPreVenda.VerificaSeExisteProduto(
  pDescricao: string): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_NOME', pDescricao, [loPartialKey, loCaseInsensitive]) then
  begin
    Result := True;
  end;
end;

end.
