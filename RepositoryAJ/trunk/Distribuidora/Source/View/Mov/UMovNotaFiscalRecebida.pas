unit UMovNotaFiscalRecebida;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,

  Data.DB,
  Vcl.StdCtrls,
  cxGridDBTableView,
  Vcl.ExtCtrls, UDMNotaFiscalRecebida,
  UManNotaFiscalRecebida, UClassGlobal, UClassNotaFiscalRecebida,
  UFtrNotaFiscalRecebida, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, JvToolEdit, Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TFrmMovNotaFiscalRecebida = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1NF_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DESTINATARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn;
    ilNotaFiscal: TImageList;
    cxgrdCadastroDBTableView1NF_PEDIDO_COMPRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DATA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_HORA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_ICMS_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ICMS_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_PRODUTOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_ICMS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ICMS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_IPI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_IPI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_SEGURO: TcxGridDBColumn;
    ImportarCTe1: TMenuItem;
    N1: TMenuItem;
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure ImportarCTe1Click(Sender: TObject);
    procedure mniAtualizaNCMCESTnoProduto1Click(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovNotaFiscalRecebida: TFrmMovNotaFiscalRecebida;

implementation

{$R *.dfm}

uses UManNotaFiscalConfig, UManNotaFiscalRecebidaImpCTe;

{ TFrmMovNotaFiscalRecebida }

procedure TFrmMovNotaFiscalRecebida.AbrirFormularioManutencao;
begin
  if (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
    FrmManNotaFiscalRecebida := TFrmManNotaFiscalRecebida.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManNotaFiscalRecebida.ShowModal;
  finally
    FrmManNotaFiscalRecebida.Release;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.Close;
  end;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovNotaFiscalRecebida.btnAlterarClick(Sender: TObject);
var
  mensagem: string;
begin
  inherited;
  try
    if (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'E') then
      raise Exception.Create('Não é possível Alterar Nota Fiscal com Status ENVIADA SINTEGRA.');
    if (not(UClassNotaFiscalRecebida.VerificarChassisDisponiveis(mensagem, DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger))) then
      if (MessageDlg(mensagem, mtConfirmation, mbYesNo, 0) = mrNo) then
         Exit;
//    if not(UClassNotaFiscalRecebida.VerificarAcertoEstoque(mensagem, DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger)) then
//      if (MessageDlg(mensagem, mtConfirmation, mbYesNo, 0) = mrNo) then
//         Exit;
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalRecebida.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManNotaFiscalConfig, FrmManNotaFiscalConfig);
  try
    FrmManNotaFiscalConfig.ShowModal;
  finally
    FreeAndNil(FrmManNotaFiscalConfig);
  end;
  // Abrir configuração
  UClassNotaFiscalRecebida.AbrirQueryConf();
end;

procedure TFrmMovNotaFiscalRecebida.btnExcluirClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'E') then
      raise Exception.Create('Não é possível Excluir Nota Fiscal com Status INFORMADA SINTEGRA.');
    if (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCALNF_PEDIDO_COMPRA.AsInteger > 0) then
    begin
      if (MessageDlg('NOTA FISCAL com PEDIDO DE COMPRA vinculado. ' + sLineBreak +
                     'PEDIDO DE COMPRA número: ' + DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCALNF_PEDIDO_COMPRA.AsString + sLineBreak +
                     'Deseja continuar?', mtWarning, mbYesNo, 0) = mrNo)
      then
        Exit;
    end;
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalRecebida.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrNotaFiscalRecebida.ShowModal;
end;

procedure TFrmMovNotaFiscalRecebida.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_NOTA_FISCAL', 'nf_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNotaFiscalRecebida.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovNotaFiscalRecebida.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassNotaFiscalRecebida.FecharQueryLista();
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrNotaFiscalRecebida);
end;

procedure TFrmMovNotaFiscalRecebida.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Nota_Fiscal_Recebida';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrNotaFiscalRecebida, FrmFtrNotaFiscalRecebida);
  // Abrir a Query que apresenta os dados no GRID
  UClassNotaFiscalRecebida.FecharQueryLista;
  UClassNotaFiscalRecebida.AbrirQueryLista();
  // Abrir configuração
  UClassNotaFiscalRecebida.AbrirQueryConf();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovNotaFiscalRecebida.ImportarCTe1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManNotaFiscalRecebidaImpCTe, FrmManNotaFiscalRecebidaImpCTe);
  try
    if (FrmManNotaFiscalRecebidaImpCTe.ShowModal = mrOk) then
      DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.Refresh;
  finally
    FreeAndNil(FrmManNotaFiscalRecebidaImpCTe);
  end;
end;

procedure TFrmMovNotaFiscalRecebida.mniAtualizaNCMCESTnoProduto1Click(Sender: TObject);
begin
  inherited;
  if (UClassNotaFiscalRecebida.Atualizar_NCM_CEST_Produto(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger)) then
    MessageDlg('Registro(s) atualizado(s) com sucesso.', mtInformation, [mbOK], 0)
  else
    MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0)
end;

end.
