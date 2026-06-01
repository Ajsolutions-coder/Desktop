unit UMovBorderoResiduo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
  Vcl.ImgList, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  cxButtons, dxSkinBasic, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, UMovPadrao, cxContainer, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxProgressBar, Vcl.ToolWin,
  Vcl.ActnMan, Vcl.ActnCtrls, cxTextEdit, cxMaskEdit, cxDropDownEdit,UClassGlobal,
  cxCheckBox, dxSkinWXI, dxUIAClasses;

type
  TFrmMovBorderoResiduo = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1BDS_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_TIPO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_QTDE_REC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_VALOR_REC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_QTDE_CREDITO_REC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_VALOR_CREDITO_REC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_QTDE_PAG: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_VALOR_PAG: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_QTDE_CREDITO_PAG: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_VALOR_CREDITO_PAG: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDS_STATUS: TcxGridDBColumn;
    ilBorderoResiduo: TImageList;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  FrmMovBorderoResiduo: TFrmMovBorderoResiduo;
  Permissao: TPermissao;

implementation

{$R *.dfm}

uses UDMBorderoResiduo, UFtrBorderoResiduo, UClassBorderoResiduo,
  UManBorderoResiduo, UClassRegistroUtilizado;

procedure TFrmMovBorderoResiduo.AbrirFormularioManutencao;
begin
  if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'BORDERO RESIDUO', DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUOBDS_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('BORDERO RESIDUO', DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUOBDS_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUOBDS_ID.AsInteger;
    FrmManBorderoResiduo := TFrmManBorderoResiduo.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBorderoResiduo.ShowModal;
  finally
    FrmManBorderoResiduo.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('BORDERO RESIDUO', DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUOBDS_ID.AsString);
  end;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovBorderoResiduo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoResiduo.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrBorderoResiduo.ShowModal;
end;

procedure TFrmMovBorderoResiduo.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    try
      //Abrir Query Filtrando
      UClassBorderoResiduo.AbrirQueryRelatorioBorderoResiduo(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUOBDS_ID.AsInteger);
      //Gerar Relatório
      GerarRelatorio;
    finally
      UClassBorderoResiduo.FecharQueryRelatorioBorderoResiduo;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovBorderoResiduo.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoResiduo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoResiduo.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled :=  (Permissao.pCancelar = 'S') and (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUOBDS_STATUS.AsString = 'A');
end;

procedure TFrmMovBorderoResiduo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoResiduo.FecharQueryLista();
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Text := SqlPadrao;
end;

procedure TFrmMovBorderoResiduo.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Bordero_Residuo';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoResiduo, FrmFtrBorderoResiduo);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoResiduo.FecharQueryLista;
  UClassBorderoResiduo.AbrirQueryLista();
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovBorderoResiduo.GerarRelatorio;
begin
  DMBorderoResiduo.frxrprtREL_BORDERO_RESIDUO.variables['vTituloRelatorio'] := QuotedStr('Listagem Borderô Resíduo');
  DMBorderoResiduo.frxrprtREL_BORDERO_RESIDUO.variables['vDescFiltros']     := QuotedStr('Borderô número: ' + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUOBDS_ID.AsString);
  DMBorderoResiduo.frxrprtREL_BORDERO_RESIDUO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMBorderoResiduo.frxrprtREL_BORDERO_RESIDUO.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
  DMBorderoResiduo.frxrprtREL_BORDERO_RESIDUO.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                               '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                               '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
  DMBorderoResiduo.frxrprtREL_BORDERO_RESIDUO.ShowReport();
end;

end.
