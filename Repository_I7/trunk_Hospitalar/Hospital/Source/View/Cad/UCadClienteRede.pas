unit UCadClienteRede;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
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
  cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadClienteRede = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1CLIR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLIR_DESCRICAO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadClienteRede: TFrmCadClienteRede;

implementation

{$R *.dfm}

uses UDMClienteRede, UClassRegistroUtilizado, UManClienteRede,
  UClassClienteRede, UClassGlobal;

procedure TFrmCadClienteRede.AbrirFormularioManutencao;
begin
  if (DMClienteRede.fdqryLISTA_CLIENTE_REDE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'REDE CLIENTE', DMClienteRede.fdqryLISTA_CLIENTE_REDECLIR_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('REDE CLIENTE', DMClienteRede.fdqryLISTA_CLIENTE_REDECLIR_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMClienteRede.fdqryLISTA_CLIENTE_REDECLIR_ID.AsInteger;
    frmManClienteRede := TfrmManClienteRede.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManClienteRede.ShowModal;
  finally
    frmManClienteRede.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('REDE CLIENTE', DMClienteRede.fdqryLISTA_CLIENTE_REDECLIR_ID.AsString);
  end;
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.Refresh;
end;

procedure TFrmCadClienteRede.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadClienteRede.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadClienteRede.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadClienteRede.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadClienteRede.edtFiltroPropertiesChange(Sender: TObject);
//var
//  vCampo, vValor: String;
//  vTodaParte: Boolean;
begin
  inherited;
//  if (cbbFiltro.ItemIndex = -1) then
//    Exit;
//  case cbbFiltro.ItemIndex of
//    0: vCampo := 'clir_id';
//    1: vCampo := 'clir_descricao';
//  end;
//  vValor := edtPesquisa.Text;
//  vTodaParte := chkTodaParte.Checked;
//  UClassClienteRede.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadClienteRede.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassClienteRede.FecharQueryLista();
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.SQL.Text := SqlPadrao;
//  FrmCadClienteRede.Release;
//  FrmCadClienteRede := nil;
end;

procedure TFrmCadClienteRede.FormShow(Sender: TObject);
begin
  vAction     :='act_Cad_Cliente_Rede';
  inherited;
  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  // Guarda Sql Query
  SqlPadrao := DMClienteRede.fdqryLISTA_CLIENTE_REDE.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassClienteRede.FecharQueryLista;
  UClassClienteRede.AbrirQueryLista();
end;

end.
