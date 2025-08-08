unit UCadSetorMov;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls;

type
  TfrmCadSetorMov = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1TIPM_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TIPM_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TIPM_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnTIPM_PRECO_USAR: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadSetorMov: TfrmCadSetorMov;

implementation

uses
  UDMSetorMov, UManSetorMov, UClassSetorMov, UDMBase, UClassRegistroUtilizado;

{$R *.dfm}

procedure TfrmCadSetorMov.AbrirFormularioManutencao;
begin
  if (DMSetorMov.fdqryLISTA_SETOR_MOV.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'SETOR MOV', DMSetorMov.fdqryLISTA_SETOR_MOVTIPM_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('SETOR MOV', DMSetorMov.fdqryLISTA_SETOR_MOVTIPM_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMSetorMov.fdqryLISTA_SETOR_MOVTIPM_ID.AsInteger;
    frmManSetorMov := TfrmManSetorMov.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManSetorMov.ShowModal;
  finally
    frmManSetorMov.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('SETOR MOV', DMSetorMov.fdqryLISTA_SETOR_MOVTIPM_ID.AsString);
  end;
  DMSetorMov.fdqryLISTA_SETOR_MOV.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadSetorMov.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSetorMov.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSetorMov.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSetorMov.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TfrmCadSetorMov.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'tipm_descricao';
    1: vCampo := 'tipm_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassSetorMov.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadSetorMov.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassSetorMov.FecharQueryLista();
  DMSetorMov.fdqryLISTA_SETOR_MOV.SQL.Text := SqlPadrao;
  frmCadSetorMov.Release;
  frmCadSetorMov := nil;
end;

procedure TfrmCadSetorMov.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Setor_Mov';
  inherited;

  Self.Height := 495;
  Self.Width := 650;

  // Guarda Sql Query
  SqlPadrao := DMSetorMov.fdqryLISTA_SETOR_MOV.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassSetorMov.FecharQueryLista;
  UClassSetorMov.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
