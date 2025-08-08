unit UCadPecasCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, Vcl.Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxButtons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadPecasCliente = class(TFrmCadPadrao)
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    bvl1: TBevel;
    cxgrdCadastroDBTableView1PCA_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_SEQUENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_NUMERO_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_QTE_OCORRENCIAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_NUMERO_MAX: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_DT_PRIMEIRA_OC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_DT_ULT_OC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao;
  public
    { Public declarations }
  end;

var
  FrmCadPecasCliente: TFrmCadPecasCliente;

implementation

{$R *.dfm}

uses UDMPecaCliente, UDMBase, UClassPecaCliente, UClassAuditoria,
  UClassRegistroUtilizado, UManPecaCliente;

procedure TFrmCadPecasCliente.AbrirFormularioManutencao;
begin
  if (DMPecaCliente.fdqryLISTA_PECA_CLIENTE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PECA CLIENTE', DMPecaCliente.fdqryLISTA_PECA_CLIENTEPCA_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PECA CLIENTE', DMPecaCliente.fdqryLISTA_PECA_CLIENTEPCA_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMPecaCliente.fdqryLISTA_PECA_CLIENTEPCA_ID.AsInteger;
    FrmManPecaCliente := TFrmManPecaCliente.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPecaCliente.ShowModal;
  finally
    FrmManPecaCliente.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PECA CLIENTE', DMPecaCliente.fdqryLISTA_PECA_CLIENTEPCA_ID.AsString);
  end;
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadPecasCliente.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadPecasCliente.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadPecasCliente.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadPecasCliente.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadPecasCliente.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'pca_descricao';
    1: vCampo := 'pca_id';
    2: vCampo := 'pca_numero_serie';
    3: vCampo := 'cli_rsocial_nome';
    4: vCampo := 'prd_descricao';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassPecaCliente.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadPecasCliente.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPecaCliente.FecharQueryLista();
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.SQL.Text := SqlPadrao;
  FrmCadPecasCliente.Release;
  FrmCadPecasCliente := nil;
end;

procedure TFrmCadPecasCliente.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Peca_Cliente';
  inherited;

  Self.Height := 700;
  Self.Width := 1200;
  // Guarda Sql Query
  SqlPadrao := DMPecaCliente.fdqryLISTA_PECA_CLIENTE.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassPecaCliente.FecharQueryLista;
  UClassPecaCliente.AbrirQueryLista();
  edtFiltro.SetFocus;

end;

end.
