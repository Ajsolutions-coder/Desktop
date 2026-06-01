unit UMovChequeRecebido;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics,
  Data.DB, cxGridCustomTableView, cxGridDBTableView,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  System.UITypes, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData,
  cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses, Vcl.Imaging.jpeg,
  cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, cxGridLevel,
  cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovChequeRecebido = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1CHR_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_VENCIMENTO_ORIGINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    ilChequeRecebido: TImageList;
    lblAberto: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Image4: TImage;
    Image5: TImage;
    Image6: TImage;
    Label2: TLabel;
    Image2: TImage;
    Label7: TLabel;
    Image7: TImage;
    Label8: TLabel;
    Image8: TImage;
    btnDevolucao: TBitBtn;
    Label9: TLabel;
    Image9: TImage;
    img4: TImage;
    img5: TImage;
    img7: TImage;
    cxgrdbclmnCadastroDBTableView1CHR_TITULAR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_TIPO_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_BANCO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_FECHAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_CAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    mniN1: TMenuItem;
    mniCartadeAnuncia1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnDevolucaoClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure mniCartadeAnuncia1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovChequeRecebido: TFrmMovChequeRecebido;

implementation

{$R *.dfm}

uses UDMChequeRecebido, UFtrChequeRecebido, UClassChequeRecebido,
  UManChequeRecebido, UClassGlobal;

procedure TFrmMovChequeRecebido.AbrirFormularioManutencao;
begin
  if (DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
    ParametroAbertura.pInteger02 := 0;          // Cliente
    ParametroAbertura.pString01  := 'MANUAL';   // Origem
    ParametroAbertura.pInteger03 := 0;          // Id Origem
    ParametroAbertura.pInteger04 := 0;          // Caixa
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManChequeRecebido.ShowModal;
  finally
    FrmManChequeRecebido.Release;
  end;
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovChequeRecebido.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS.AsString <> 'AB') then
  begin
    MessageDlg('Só é possivel alterar Cheque Recebido com  Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovChequeRecebido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS.AsString <> 'AB') then
  begin
    MessageDlg('Só é possivel Cancelar Cheque Recebido com  Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  if not(DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDOCHR_FECHAMENTO.IsNull) then
  begin
    MessageDlg('Não é possível cancelar Borderô, vinculado a Fechamento de Caixa - VERIFIQUE', mtInformation, [mbOK], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovChequeRecebido.btnDevolucaoClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'D';
  if (DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS.AsString = 'CN') then
  begin
    MessageDlg('Não é possível lançar Devolução de Cheque com Situação CANCELADO', mtInformation, [mbYes], 0);
    Exit;
  end;
  if (DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO.AsString = 'CI') then
  begin
    MessageDlg('Não é possível lançar Devolução de Cheque com Situação INADIPLENTE', mtInformation, [mbYes], 0);
    Exit;
  end;
  if (DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS.AsString = 'AB') then
  begin
    MessageDlg('Não é possível lançar Devolução de Cheque com Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovChequeRecebido.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if (DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS.AsString <> 'AB') then
  begin
    MessageDlg('Só é possivel Excluir Cheque Recebido com  Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  if not(DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDOCHR_FECHAMENTO.IsNull) then
  begin
    MessageDlg('Não é possível cancelar Borderô, vinculado a Fechamento de Caixa - VERIFIQUE', mtInformation, [mbOK], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovChequeRecebido.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrChequeRecebido.ShowModal;
end;

procedure TFrmMovChequeRecebido.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_CHEQUE_RECEBIDO', 'chr_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovChequeRecebido.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovChequeRecebido.cxgrdCadastroDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1CHR_STATUS.Index] = 'AB')
    and (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1CHR_DT_VENCIMENTO.Index] < Date))then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmMovChequeRecebido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassChequeRecebido.FecharQueryLista();
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrChequeRecebido);
  FrmMovChequeRecebido.Release;
  FrmMovChequeRecebido := nil;
end;

procedure TFrmMovChequeRecebido.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F5) then
    btnDevolucao.Click;

  if (Key = VK_F9) and (DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    mniCartadeAnuncia1.Click;
end;

procedure TFrmMovChequeRecebido.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Cheque_Recebido';
  inherited;
  Self.Height := 650;
  Self.Width := 1000;
  // Guarda Sql Query
  SqlPadrao := DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrChequeRecebido, FrmFtrChequeRecebido);
  // Abrir a Query que apresenta os dados no GRID
  UClassChequeRecebido.FecharQueryLista;
  UClassChequeRecebido.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovChequeRecebido.mniCartadeAnuncia1Click(Sender: TObject);
begin
  inherited;
  DMChequeRecebido.frxRelCartaAnuencia.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMChequeRecebido.frxRelCartaAnuencia.variables['vValorExtenso'] := QuotedStr('(' +
                                                                               TGlobal.GetInstance.valorPorExtenso(DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsCurrency) +
                                                                               ').');
  DMChequeRecebido.frxRelCartaAnuencia.variables['vDataDcto'] := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + FormatDateTime('dddddd',Now));
  DMChequeRecebido.frxRelCartaAnuencia.variables['vResponsavel'] := QuotedStr(TGlobal.GetInstance.EmpContato);
  DMChequeRecebido.frxRelCartaAnuencia.ShowReport();
end;

end.
