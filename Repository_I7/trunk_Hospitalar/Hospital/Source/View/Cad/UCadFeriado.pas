unit UCadFeriado;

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
  Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmCadFeriado = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1FER_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FER_DIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FER_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FER_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FER_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FER_REPETIR_ANOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FER_TIPO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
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
  frmCadFeriado: TfrmCadFeriado;

implementation

{$R *.dfm}

uses UDMFeriado, UClassFeriado, UClassRegistroUtilizado, UManFeriado,
  UClassGlobal;

procedure TfrmCadFeriado.AbrirFormularioManutencao;
begin
  if (DMFeriado.fdqryLISTA_FERIADOS.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'FERIADOS', DMFeriado.fdqryLISTA_FERIADOSFER_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('FERIADOS', DMFeriado.fdqryLISTA_FERIADOSFER_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMFeriado.fdqryLISTA_FERIADOSFER_ID.AsInteger;
    frmManFeriado := TfrmManFeriado.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManFeriado.ShowModal;
  finally
    frmManFeriado.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('FERIADO', DMFeriado.fdqryLISTA_FERIADOSFER_ID.AsString);
  end;
  DMFeriado.fdqryLISTA_FERIADOS.Refresh;
end;

procedure TfrmCadFeriado.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadFeriado.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadFeriado.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadFeriado.edtFiltroPropertiesChange(Sender: TObject);
//var
//  vCampo, vValor: String;
//  vTodaParte: Boolean;
begin
  inherited;
//  if (cbbFiltro.ItemIndex = -1) then
//    Exit;
//  case cbbFiltro.ItemIndex of
//    0: vCampo := 'fer_id';
//    1: vCampo := 'fer_descricao';
//  end;
//  vValor := edtPesquisa.Text;
//  vTodaParte := chkTodaParte.Checked;
//  UClassFeriado.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadFeriado.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassFeriado.FecharQueryLista();
  DMFeriado.fdqryLISTA_FERIADOS.SQL.Text := SqlPadrao;
//  frmCadFeriado.Release;
//  frmCadFeriado := nil;
end;

procedure TfrmCadFeriado.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Feriado';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMFeriado.fdqryLISTA_FERIADOS.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassFeriado.FecharQueryLista;
  UClassFeriado.AbrirQueryLista();
end;

end.
