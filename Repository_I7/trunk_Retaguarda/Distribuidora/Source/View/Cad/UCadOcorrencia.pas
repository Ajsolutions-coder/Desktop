unit UCadOcorrencia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.ImgList, dxPSCore,
  dxPScxCommon, Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox, System.ImageList, cxButtons,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmCadOcorrencia = class(TFrmCadPadrao)
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    cxgrdCadastroDBTableView1OCO_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OCO_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OCO_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OCO_FATOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OCO_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OCO_STATUS: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadOcorrencia: TfrmCadOcorrencia;

implementation

{$R *.dfm}

uses UDMOcorrencia, UDMBase, UClassRegistroUtilizado, UManOcorrencia,
  UClassOcorrencia;

{ TfrmCadOcorrencia }

procedure TfrmCadOcorrencia.AbrirFormularioManutencao;
begin
  if (DMOcorrencia.fdqryLISTA_OCORRENCIA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'OCORRÊNCIAS', DMOcorrencia.fdqryLISTA_OCORRENCIAOCO_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('OCORRÊNCIAS', DMOcorrencia.fdqryLISTA_OCORRENCIAOCO_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMOcorrencia.fdqryLISTA_OCORRENCIAOCO_ID.AsInteger;
    frmManOcorrencia := TfrmManOcorrencia.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManOcorrencia.ShowModal;
  finally
    frmManOcorrencia.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('OCORRÊNCIAS', DMOcorrencia.fdqryLISTA_OCORRENCIAOCO_ID.AsString);
  end;
  DMOcorrencia.fdqryLISTA_OCORRENCIA.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadOcorrencia.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadOcorrencia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadOcorrencia.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadOcorrencia.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadOcorrencia.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'oco_descricao';
    1: vCampo := 'oco_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassOcorrencia.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadOcorrencia.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Ocorrencias';
  inherited;
  Self.Height := 620;
  Self.Width := 800;
  // Guarda Sql Query
  SqlPadrao := DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassOcorrencia.FecharQueryLista;
  UClassOcorrencia.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
