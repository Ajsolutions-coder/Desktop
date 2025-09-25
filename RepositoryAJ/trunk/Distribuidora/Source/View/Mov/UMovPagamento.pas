unit UMovPagamento;

interface

uses
  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics,

  Data.DB,
  Vcl.StdCtrls,
  cxGridCustomTableView, cxGridDBTableView,
  Vcl.ExtCtrls, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData,
  cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses, Vcl.Imaging.jpeg,
  cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, cxGridLevel,
  cxGridCustomView, cxGrid, Vcl.Buttons, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, Vcl.Menus, System.ImageList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, UMovPadrao,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxContainer,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCheckBox;

type
  TFrmMovPagamento = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1PAG_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_FORNECEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    ilPagamento: TImageList;
    cxgrdCadastroDBTableView1PAG_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DATA_ULT_PAG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_PAGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PARCELA: TcxGridDBColumn;
    gridItensDBTableView1FOR_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnPAG_STATUS_DUPLICATA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovPagamento: TFrmMovPagamento;

implementation

{$R *.dfm}

uses UDMPagamento, UFtrPagamento, UClassPagamento, UManPagamento, UClassGlobal;

procedure TFrmMovPagamento.AbrirFormularioManutencao;
begin
  if (DMPagamento.fdqryLISTA_PAGAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMPagamento.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger;
    ParametroAbertura.pInteger02 := 0;
    ParametroAbertura.pInteger03 := 0;
    ParametroAbertura.pInteger04 := 0;
    ParametroAbertura.pInteger05 := 0;
    FrmManPagamento := TFrmManPagamento.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPagamento.ShowModal;
  finally
    FrmManPagamento.Release;
  end;
  DMPagamento.fdqryLISTA_PAGAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovPagamento.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMPagamento.fdqryLISTA_PAGAMENTOPAG_STATUS.AsString = 'BX') then
  begin
    MessageDlg('Não é possível alterar pagamento com status BAIXADO', mtInformation, [mbYes], 0);
    Exit;
  end;
  if (DMPagamento.fdqryLISTA_PAGAMENTOPAG_STATUS.AsString = 'CN') then
  begin
    MessageDlg('Não é possível alterar pagamento com status CANCELADO', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPagamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMPagamento.fdqryLISTA_PAGAMENTOPAG_STATUS.AsString <> 'AB') then
  begin
    MessageDlg('Só é possivel cancelar Recebimento com  Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPagamento.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if (DMPagamento.fdqryLISTA_PAGAMENTOPAG_ORIGEM.AsString <> 'MANUAL') then
  begin
    MessageDlg('Só é possivel excluir Recebimento do tipo MANUAL', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPagamento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrPagamento.ShowModal;
end;

procedure TFrmMovPagamento.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    try
      //Abrir Query Filtrando
      UClassPagamento.AbrirQueryComprovante(DMPagamento.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger);
      //Gerar Relatório
      if (DMPagamento.fdqryReciboLancamento.RecordCount > 0) then
      begin
        DMPagamento.frxReciboLancamento.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPagamento.frxReciboLancamento.ShowReport();
      end;
    finally
      UClassPagamento.FecharQueryComprovante;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPagamento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_PAGAMENTO', 'pag_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPagamento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPagamento.cxgrdCadastroDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (((AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PAG_STATUS.Index] = 'AB')
    or (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PAG_STATUS.Index] = 'PB'))
    and (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PAG_DT_VENCIMENTO.Index] < Date))then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;;
  end;
end;

procedure TFrmMovPagamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassPagamento.FecharQueryLista();
  DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Text := SqlPadrao;
end;

procedure TFrmMovPagamento.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Pagamento';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrPagamento, FrmFtrPagamento);
  // Abrir a Query que apresenta os dados no GRID
  UClassPagamento.FecharQueryLista;
  UClassPagamento.AbrirQueryLista();
  cxgrdcadastro.SetFocus;

end;

end.
