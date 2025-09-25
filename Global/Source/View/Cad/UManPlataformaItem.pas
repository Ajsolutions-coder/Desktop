unit UManPlataformaItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManPlataformaItem = class(TFrmManPadrao)
    pnl1: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    btnFiltrar: TBitBtn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    grpSubGrupo: TGroupBox;
    edtCodigoSubGrupo: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1PRD_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView1PRD_PRECO_VENDA_VAREJO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoSubGrupoButtonClick(Sender: TObject);
    procedure edtCodigoSubGrupoExit(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosSubGrupo;

  public
    { Public declarations }
  end;

var
  frmManPlataformaItem: TfrmManPlataformaItem;
    vStatus, vGrupo, vSubGrupo, vMarca: string;


implementation

uses
  UDMProduto, UClassGlobal, UDMDelivery, UClassDelivery, UntPesquisar, UDMProdGrupo, UClassProdGrupo, UClassProdSubGrupo, UDMProdSubGrupo, UClassProdMarca, UDMProdMarca;

{$R *.dfm}

procedure TfrmManPlataformaItem.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassDelivery.AlterarSelecaoProdutos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPlataformaItem.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassDelivery.AlterarSelecaoProdutos('N');
    UClassDelivery.AbrirQueryPlataformaItem(vGrupo, vSubGrupo, vMarca);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPlataformaItem.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassDelivery.AlterarSelecaoProdutos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPlataformaItem.CarregarDadosGrupo;
begin

end;

procedure TfrmManPlataformaItem.CarregarDadosMarca;
begin

end;

procedure TfrmManPlataformaItem.CarregarDadosSubGrupo;
begin

end;

procedure TfrmManPlataformaItem.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TfrmManPlataformaItem.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPlataformaItem.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdMarca.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      CarregarDadosMarca;
      edtCodigoMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TfrmManPlataformaItem.edtCodigoSubGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    // Abrir Query Lista Grupo para Lookup
    UClassProdSubGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupo;
      edtCodigoSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdSubGrupo.FecharQueryLista;
  end;

end;

procedure TfrmManPlataformaItem.edtCodigoSubGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSubGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPlataformaItem.FormShow(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
end;

procedure TfrmManPlataformaItem.PreencherFiltros;
begin

end;

end.
