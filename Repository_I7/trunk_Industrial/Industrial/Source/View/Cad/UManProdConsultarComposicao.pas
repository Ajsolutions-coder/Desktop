unit UManProdConsultarComposicao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, STrUtils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxContainer, cxTL, cxMaskEdit, cxImageComboBox, cxTLdxBarBuiltInMenu,
  cxInplaceContainer, cxDBTL, cxTLData, cxTextEdit, Vcl.Mask, JvExMask,
  JvToolEdit, UDMProduto, cxCalendar, UClassProduto, UntPesquisar, UClassGlobal;

type
  TFrmManProdConsultarComposicao = class(TFrmManPadrao)
    pnl15: TPanel;
    edtProduto: TJvComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    lbl52: TLabel;
    Label1: TLabel;
    cxgrdComposicao: TcxGrid;
    cxgrdbtblvwComposicao: TcxGridDBTableView;
    cxgrdlvl6: TcxGridLevel;
    cxgrdbtblvwComposicaoPRDC_MATERIA_PRIMA: TcxGridDBColumn;
    cxgrdbtblvwComposicaoPRDC_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwComposicaoPRDC_DT_INICIO: TcxGridDBColumn;
    cxgrdbtblvwComposicaoPRDC_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwComposicaoPRDC_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwComposicaoPRD_MAT_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwComposicaoPRODUTO_PAI: TcxGridDBColumn;
    btnFiltrar: TBitBtn;
    edtTipoProduto: TcxTextEdit;
    Label2: TLabel;
    btnImprimir: TBitBtn;
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtProdutoButtonClick(Sender: TObject);
    procedure edtProdutoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure CarregarDadosProduto;
  public
    { Public declarations }
  end;

var
  FrmManProdConsultarComposicao: TFrmManProdConsultarComposicao;

implementation

{$R *.dfm}

procedure TFrmManProdConsultarComposicao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := MrCancel;
end;

procedure TFrmManProdConsultarComposicao.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManProdConsultarComposicao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  UClassProduto.AbrirProdComp(StrToIntDef(edtProduto.Text, 0));
  cxgrdbtblvwComposicao.DataController.Groups.FullExpand;
end;

procedure TFrmManProdConsultarComposicao.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    if (DMProduto.fdqryLISTA_PROD_COMP.RecordCount > 0) then
    begin
      UClassProduto.ImprimirComposicao(edtTipoProduto.Text + ': ' + edtProduto.Text + ' - ' + edtDescricaoProduto.Text);
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManProdConsultarComposicao.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (edtProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtProduto.Text));
  try
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtProduto.Clear;
      edtProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    case AnsiIndexStr(vProduto.PrdTipoProduto, ['P', 'V', 'E', 'M', 'U', 'B', 'S']) of
      0: edtTipoProduto.Text := 'PRODUTO ACABADO';
      1: edtTipoProduto.Text := 'VOLUME';
      2: edtTipoProduto.Text := 'EMBALAGEM';
      3: edtTipoProduto.Text := 'MATÉRIA PRIMA';
      4: edtTipoProduto.Text := 'USO E CONSUMO';
      5: edtTipoProduto.Text := 'BALANÇA';
      6: edtTipoProduto.Text := 'SERVIÇO';
    end;
  finally
    DMProduto.fdqryLISTA_PROD_COMP.Close;
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManProdConsultarComposicao.edtProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtProduto.SetFocus;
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

procedure TFrmManProdConsultarComposicao.edtProdutoExit(Sender: TObject);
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

procedure TFrmManProdConsultarComposicao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMProduto.fdqryLISTA_PROD_COMP.Close;
end;

procedure TFrmManProdConsultarComposicao.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = vk_F1) then
  begin
    CarregarDadosProduto;
    btnFiltrar.Click;
  end;

  if (Key = vk_F8) then
  begin
    btnImprimir.Click;
  end;
end;

procedure TFrmManProdConsultarComposicao.FormShow(Sender: TObject);
begin
  inherited;
  btnCancelar.Visible := False;
  btnConfirmar.Visible := False;
  btnFechar.Visible := True;
  edtProduto.SetFocus;
end;

end.
