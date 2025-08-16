unit UManCotacaoImportarProdutos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGroupBox, cxRadioGroup, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Buttons,
  dxLayoutLookAndFeels, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, cxButtons,
  dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxScrollbarAnnotations;

type
  TFrmManCotacaoImportarProduto = class(TFrmManPadrao)
    grpGrupo: TGroupBox;
    btnPesquisarGrupo: TSpeedButton;
    cbbGrupo: TcxLookupComboBox;
    grpMarca: TGroupBox;
    btnPesquisarMarca: TSpeedButton;
    cbbMarca: TcxLookupComboBox;
    grpAcimaMinimo: TGroupBox;
    lbl1: TLabel;
    Label1: TLabel;
    edtAcimaMinimo: TJvCalcEdit;
    edtDiaSugestao: TJvCalcEdit;
    grpOpcoesProdutos: TGroupBox;
    rdgrpOpcoesProduto: TcxRadioGroup;
    grpOpcoesQtde: TGroupBox;
    rdgrpOpcoesQtde: TcxRadioGroup;
    grpTipoEstoque: TGroupBox;
    rdgrpTipoEstoque: TcxRadioGroup;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure AbrirFerramentaInclusaoPedidoCompra();

    var
      vGrupo, vMarca, vTipoEstoque, vOpcaoProduto, vOpcaoQtde: Integer;
      vAcimaMinimo: Currency;

  public
    { Public declarations }
  end;

var
  FrmManCotacaoImportarProduto: TFrmManCotacaoImportarProduto;

implementation

{$R *.dfm}

uses UDMProdGrupo, UDMProdMarca, UClassProdGrupo, UClassProdMarca, UClassGlobal,
  UClassCotacaoItem, UDMProduto, UManProdutoAnalisarComprar,
  UClassProduto;

procedure TFrmManCotacaoImportarProduto.AbrirFerramentaInclusaoPedidoCompra();
var
  vSqlPadrao: string;
begin
  inherited;
  vSqlPadrao := DMProduto.fdqryLISTA_PRODUTO_ANALISE.SQL.Text;
  Application.CreateForm(TFrmManProdutoAnalisarComprar, FrmManProdutoAnalisarComprar);
  try
    FrmManProdutoAnalisarComprar.Caption := 'Analisar estoque para Cotação';
    FrmManProdutoAnalisarComprar.Acao := 'COTACAO';
    FrmManProdutoAnalisarComprar.cbbTipo.ItemIndex := 0;
    if (FrmManProdutoAnalisarComprar.ShowModal = mrOk) then
    begin
      if (DMProduto.fdqryLISTA_PRODUTO_ANALISE.Active) then
        TCotacaoItem.GerarPedidoCompraSugestao;
      ModalResult := mrOk;
    end;
  finally
    FreeAndNil(FrmManProdutoAnalisarComprar);
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.SQL.Text := vSqlPadrao;
    UClassProduto.DesmarcarTodosProdutos(DMProduto.fdtrnsProduto);
    UClassProduto.FecharProdutoAnalise();
  end;
end;
procedure TFrmManCotacaoImportarProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManCotacaoImportarProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;

    if rdgrpOpcoesProduto.ItemIndex = 3 then
    begin
      if edtDiaSugestao.value = 0 then
      begin
        AbrirFerramentaInclusaoPedidoCompra();
        exit;
      end
      else
        TCotacaoItem.ImportarProdutosSugestao(vGrupo, vMarca, vTipoEstoque, vOpcaoProduto, vOpcaoQtde , edtDiaSugestao.AsInteger);
    end
    else
      TCotacaoItem.ImportarProdutos(vGrupo, vMarca, vTipoEstoque, vOpcaoProduto, vOpcaoQtde , vAcimaMinimo);

    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoImportarProduto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryPesquisa;
  UClassProdMarca.FecharQueryPesquisa;
end;

procedure TFrmManCotacaoImportarProduto.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  pgcManutencao.ActivePageIndex := 0;
  btnConfirmar.Visible := True;
  btnCancelar.Visible := True;
  UClassProdGrupo.AbrirQueryPesquisa;
  UClassProdMarca.AbrirQueryPesquisa;
end;

procedure TFrmManCotacaoImportarProduto.PreencherFiltros;
begin
  if (cbbGrupo.Text <> EmptyStr) then
    vGrupo   := cbbGrupo.Properties.ListSource.DataSet.FieldByName('pgru_id').AsInteger
  else
    vGrupo := 0;

  if (cbbMarca.Text <> EmptyStr) then
    vMarca   := cbbMarca.Properties.ListSource.DataSet.FieldByName('pmar_id').AsInteger
  else
    vMarca := 0;

  vTipoEstoque  := rdgrpTipoEstoque.ItemIndex;
  vOpcaoProduto := rdgrpOpcoesProduto.ItemIndex;
  vOpcaoQtde    := rdgrpOpcoesQtde.ItemIndex;
  vAcimaMinimo  := edtAcimaMinimo.Value;
end;




end.
