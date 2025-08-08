unit UFrmMovBorderoCobrancaEmpresa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, UMovPadrao,
  cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls;

type
  TfrmMovBorderoCobrancaEmpresa = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1BDC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_LOGIN: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    act_Finalizado: TAction;
    cxgrdbclmnCadastroDBTableView1BDC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDC_DT_FINAL: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure act_FinalizadoExecute(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovBorderoCobrancaEmpresa: TfrmMovBorderoCobrancaEmpresa;

implementation

{$R *.dfm}

uses UDMBorderoCobranca, UDMBase, UClassBorderoCobranca, UFrmManBorderoCobranca,
  UFtrBorderoCobranca;

procedure TfrmMovBorderoCobrancaEmpresa.AbrirFormularioManutencao;
begin
  if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_EBDC_ID.AsInteger;
    ParametroAbertura.pString01 := 'E';
    frmManBorderoCobranca := TfrmManBorderoCobranca.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManBorderoCobranca.ShowModal;
  finally
    frmManBorderoCobranca.Release;
  end;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.Refresh;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovBorderoCobrancaEmpresa.act3Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TfrmMovBorderoCobrancaEmpresa.actExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TfrmMovBorderoCobrancaEmpresa.act_FinalizadoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TfrmMovBorderoCobrancaEmpresa.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_EBDC_STATUS.AsString = 'F') then
    raise Exception.Create('Cobrança já foi finalizada.');

  AbrirFormularioManutencao;
end;

procedure TfrmMovBorderoCobrancaEmpresa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if ((DMBorderoCobranca.fdqryLISTA_BORDERO_COB_EBDC_STATUS.AsString = 'B') or
     (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_EBDC_STATUS.AsString = 'E'))
  then
    MessageDlg('Cobrança possui boletos vinculados. Impossível cancelar.' , mtWarning, [mbOK], 0)
  else
    AbrirFormularioManutencao;
end;

procedure TfrmMovBorderoCobrancaEmpresa.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmftrBorderoCobranca.ShowModal;
end;

procedure TfrmMovBorderoCobrancaEmpresa.btnImprimirClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  ParametroAbertura.pInteger01 := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_EBDC_ID.AsInteger;
  UClassBorderoCobranca.IniciarCadastro('V', ParametroAbertura);

  // Abrir Query Boletos
  try
    UClassBorderoCobranca.FiltrarQueryListaBoletos(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_EBDC_ID.AsInteger, 0);

    if (DMBorderoCobranca.fdqryLISTA_BOLETO.RecordCount > 0) then
    begin
      UClassBorderoCobranca.ImprimirBoletosCarne('C');

      DMBorderoCobranca.fdqryTB_BORDERO_COB.Edit;
        DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString := 'F';
      DMBorderoCobranca.fdqryTB_BORDERO_COB.Post;
    end;

  finally
    DMBorderoCobranca.fdqryLISTA_BOLETO.Close;
  end;

  UClassBorderoCobranca.FinalizarCadastro('CON', 'V');
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.Refresh;
end;

procedure TfrmMovBorderoCobrancaEmpresa.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovBorderoCobrancaEmpresa.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovBorderoCobrancaEmpresa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoCobranca.FecharQueryListaEmpresa();
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.SQL.Text := SqlPadrao;
//  FreeAndNil(frmftrBorderoCobranca);
//  frmMovBorderoCobrancaEmpresa.Release;
//  frmMovBorderoCobrancaEmpresa := nil;
end;

procedure TfrmMovBorderoCobrancaEmpresa.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Bordero_Negociacao';
  inherited;
//  Self.Height := 545;
//  Self.Width := 959;
  // Guarda Sql Query
  SqlPadrao := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_E.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoCobranca, FrmFtrBorderoCobranca);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoCobranca.FecharQueryListaCobEmpresa;
  UClassBorderoCobranca.AbrirQueryListaCobEmpresa();
  cxgrdcadastro.SetFocus;
end;

end.
