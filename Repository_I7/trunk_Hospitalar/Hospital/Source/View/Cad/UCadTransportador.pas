unit UCadTransportador;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxContainer,
  Data.DB,

  cxGridDBTableView, cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.Buttons,
  Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmCadTransportador = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1TRANSP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRANSP_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRANSP_FANTASIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRANSP_CPF_CNPJ: TcxGridDBColumn;
    pnlLegenda: TPanel;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img4: TImage;
    ilTransportador: TImageList;
    cxgrdbclmnCadastroDBTableView1TRANSP_STATUS: TcxGridDBColumn;
    bvl1: TBevel;
    grp2: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    img3: TImage;
    img2: TImage;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaParteClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadTransportador: TfrmCadTransportador;

implementation

{$R *.dfm}

uses UDMTransportador, UManTransportador, UClassTransportador,
  UClassRegistroUtilizado, UClassGlobal;

procedure TfrmCadTransportador.AbrirFormularioManutencao;
begin
  if (DMTransportador.fdqryLISTA_TRANSPORTADOR.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'TRANSPORTADOR', DMTransportador.fdqryLISTA_TRANSPORTADORTRANSP_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('TRANSPORTADOR', DMTransportador.fdqryLISTA_TRANSPORTADORTRANSP_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMTransportador.fdqryLISTA_TRANSPORTADORTRANSP_ID.AsInteger;
    FrmManTransportador := TfrmManTransportador.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('TRANSPORTADOR', DMTransportador.fdqryLISTA_TRANSPORTADORTRANSP_ID.AsString);
  end;
  DMTransportador.fdqryLISTA_TRANSPORTADOR.Refresh;
end;

procedure TfrmCadTransportador.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTransportador.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTransportador.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTransportador.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTransportador.chkTodaParteClick(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(self);
end;

procedure TfrmCadTransportador.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'transp_rsocial_nome';
    1: vCampo := 'transp_fantasia';
    2: vCampo := 'transp_id';
    3: vCampo := 'transp_cpf_cnpj';
  end;
  vValor := edtPesquisa.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassTransportador.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadTransportador.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassTransportador.FecharQueryLista();
  DMTransportador.fdqryLISTA_TRANSPORTADOR.SQL.Text := SqlPadrao;
  frmCadTransportador.Release;
  frmCadTransportador := nil;
end;

procedure TfrmCadTransportador.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Transportador';
  inherited;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaTransportador = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  // Guarda Sql Query
  SqlPadrao := DMTransportador.fdqryLISTA_TRANSPORTADOR.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassTransportador.FecharQueryLista;
  UClassTransportador.AbrirQueryLista();
end;

end.
