unit UMovBorderoComissao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxButtons,
  Vcl.Buttons, Vcl.ExtCtrls, UDMBorderoComissao, UFtrBorderoComissao,
  UClassBorderoComissao, UManBorderoComissao, UDMBase, cxImageComboBox,
  dxGDIPlusClasses, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovBorderoComissao = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1BDC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_DT_INICIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_DT_FINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_TOTAL_VENDAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_TOTAL_DEVOLUCAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_BC_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_TOTAL_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_SALDO_FLEX: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_TIPO_DESC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_TIPO_ACREC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_VALOR_META: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    lblAberto: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    img4: TImage;
    img5: TImage;
    img7: TImage;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovBorderoComissao: TFrmMovBorderoComissao;

implementation

uses
  UClassGlobal;

{$R *.dfm}

procedure TFrmMovBorderoComissao.AbrirFormularioManutencao;
begin
  if (DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_ID.AsInteger;
    ParametroAbertura.pInteger02 := 0;
    ParametroAbertura.pString01 := EmptyStr;
    FrmManBorderoComissao := TFrmManBorderoComissao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBorderoComissao.ShowModal;
  finally
    FrmManBorderoComissao.Release;
  end;
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovBorderoComissao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoComissao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoComissao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoComissao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrBorderoComissao.ShowModal;
end;

procedure TFrmMovBorderoComissao.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    try

      UClassBorderoComissao.AbrirListaPedidosVenda(DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_VENDEDOR.AsInteger,
                                                   DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_DT_INICIAL.AsDateTime,
                                                   DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_DT_FINAL.AsDateTime,
                                                   DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_TIPO.AsString);

      UClassBorderoComissao.AbrirListaDevolucoes(DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_VENDEDOR.AsInteger,
                                                   DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_DT_INICIAL.AsDateTime,
                                                   DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_DT_FINAL.AsDateTime);

      if (DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.RecordCount > 0) then
      begin
        DMBorderoComissao.frxREL_BORDERO_COMISSAO.variables['vTituloRelatorio'] := QuotedStr('Borderô Comissão');
        DMBorderoComissao.frxREL_BORDERO_COMISSAO.variables['vDescFiltros']     := QuotedStr('Período: ' +
                                                                                   FormatDateTime('DD/MM/YYYY', DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_DT_INICIAL.AsDateTime) +
                                                                                   ' até ' +
                                                                                   FormatDateTime('DD/MM/YYYY', DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_DT_FINAL.AsDateTime));
        DMBorderoComissao.frxREL_BORDERO_COMISSAO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMBorderoComissao.frxREL_BORDERO_COMISSAO.variables['vCodigoBordero']   := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMBorderoComissao.frxREL_BORDERO_COMISSAO.variables['vDataBordero']     := QuotedStr(FormatDateTime('DD/MM/YYYY', DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_DT_EMISSAO.AsDateTime));
        DMBorderoComissao.frxREL_BORDERO_COMISSAO.variables['vRepresentante']   := QuotedStr(DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOBDC_VENDEDOR.AsString +
                                                                                   ' - ' +
                                                                                   DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAOVDR_RSOCIAL_NOME.AsString);
        DMBorderoComissao.frxREL_BORDERO_COMISSAO.ShowReport();
      end;
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
      end;
    end;
  finally
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Close;
    DMBorderoComissao.fdqryLISTA_DEVOLUCAO.Close;
  end;
end;

procedure TFrmMovBorderoComissao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoComissao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoComissao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoComissao.FecharQueryLista();
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrBorderoComissao);
  FrmMovBorderoComissao.Release;
  FrmMovBorderoComissao := nil;
end;

procedure TFrmMovBorderoComissao.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Bordero_comissao';
  inherited;
  Self.Height := 640;
  Self.Width := 1200;
  // Guarda Sql Query
  SqlPadrao := DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoComissao, FrmFtrBorderoComissao);
  UClassBorderoComissao.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
