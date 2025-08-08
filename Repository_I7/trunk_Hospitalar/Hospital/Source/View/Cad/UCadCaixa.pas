unit UCadCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.ImgList, dxPSCore,
  dxPScxCommon, Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu,
  dxGDIPlusClasses, cxImageComboBox, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, cxButtons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls;

type
  TfrmCadCaixa = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1CAX_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CAX_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CAX_TIPO: TcxGridDBColumn;
    bvl1: TBevel;
    cxgrdbclmnCadastroDBTableView1CAX_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadCaixa: TfrmCadCaixa;

implementation

{$R *.dfm}

uses UDMCaixa, UClassRegistroUtilizado, UClassCaixa, UManCaixa, UDMBase;

procedure TfrmCadCaixa.AbrirFormularioManutencao;
begin
  if (DMCaixa.fdqryLISTA_CAIXA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'CAIXA', DMCaixa.fdqryLISTA_CAIXACAX_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('CAIXA', DMCaixa.fdqryLISTA_CAIXACAX_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMCaixa.fdqryLISTA_CAIXACAX_ID.AsInteger;
    frmManCaixa := TfrmManCaixa.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManCaixa.ShowModal;
  finally
    frmManCaixa.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('CAIXA', DMCaixa.fdqryLISTA_CAIXACAX_ID.AsString);
  end;
  DMCaixa.fdqryLISTA_CAIXA.Refresh;
end;

procedure TfrmCadCaixa.act3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TfrmCadCaixa.actExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TfrmCadCaixa.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadCaixa.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadCaixa.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadCaixa.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadCaixa.edtFiltroPropertiesChange(Sender: TObject);
//var
//  vCampo, vValor: String;
//  vTodaParte: Boolean;
begin
  inherited;
//  if (cbbFiltro.ItemIndex = -1) then
//    Exit;
//  case cbbFiltro.ItemIndex of
//    0: vCampo := 'pcax_descricao';
//    1: vCampo := 'pcax_id';
//  end;
//  vValor := edtPesquisa.Text;
//  vTodaParte := chkTodaParte.Checked;
//  UClassCaixa.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadCaixa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassCaixa.FecharQueryLista();
  DMCaixa.fdqryLISTA_CAIXA.SQL.Text := SqlPadrao;
//  frmCadCaixa.Release;
//  frmCadCaixa := nil;
end;

procedure TfrmCadCaixa.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Caixa';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMCaixa.fdqryLISTA_CAIXA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassCaixa.FecharQueryLista;
  UClassCaixa.AbrirQueryLista();
end;

end.
