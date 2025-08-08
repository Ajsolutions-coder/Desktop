unit UCadSenhaLiberacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxImageComboBox, Vcl.ImgList, cxGridCustomPopupMenu, cxGridPopupMenu,
  Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList, dxPSCore,
  dxPScxCommon, cxButtons, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmCadSenhaLiberacao = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1SEN_LIB_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SEN_LIB_DATA_CADASTRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SEN_LIB_STATUS: TcxGridDBColumn;
    ilSenha: TImageList;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    procedure btnAlterarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaParteClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);

  private
    { Private declarations }
    procedure AbrirFormularioManutencao;
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  frmCadSenhaLiberacao: TfrmCadSenhaLiberacao;

implementation

{$R *.dfm}

uses UDMSenhaLiberacao, UClassRegistroUtilizado, UManSenhaLiberacao, UClassSenhaLiberacao;

procedure TfrmCadSenhaLiberacao.AbrirFormularioManutencao;
begin
  if (DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'REGISTRO DE SENHA', DMSenhaLiberacao.fdqryLISTA_LIB_SENHASEN_LIB_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
    UClassRegistroUtilizado.IncluirRegistroUtilizado('REGISTRO DE SENHA', DMSenhaLiberacao.fdqryLISTA_LIB_SENHASEN_LIB_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMSenhaLiberacao.fdqryLISTA_LIB_SENHASEN_LIB_ID.AsInteger;
    FrmManSenhaLiberacao := TFrmManSenhaLiberacao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManSenhaLiberacao.ShowModal;
  finally
    FrmManSenhaLiberacao.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('REGISTRO DE SENHA', DMSenhaLiberacao.fdqryLISTA_LIB_SENHASEN_LIB_ID.AsString);
  end;
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.Refresh;
  edtFiltro.SetFocus;
end;


procedure TfrmCadSenhaLiberacao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSenhaLiberacao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSenhaLiberacao.btnImprimirClick(Sender: TObject);
begin
  inherited;
  GerarRelatorio;
end;

procedure TfrmCadSenhaLiberacao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSenhaLiberacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSenhaLiberacao.chkTodaParteClick(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(self);
end;

procedure TfrmCadSenhaLiberacao.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'sen_lib_id';
    1: vCampo := 'sen_lib_nome_responsavel';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassSenhaLiberacao.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadSenhaLiberacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassSenhaLiberacao.FecharQueryLista();
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.SQL.Text := SqlPadrao;
  frmCadSenhaLiberacao.Release;
  frmCadSenhaLiberacao := nil;
end;

procedure TfrmCadSenhaLiberacao.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Senha_Liberacao';
  inherited;
 // Self.Height := 500;
  Self.Width := 815;
  // Guarda Sql Query
  SqlPadrao := DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassSenhaLiberacao.FecharQueryLista;
  UClassSenhaLiberacao.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

procedure TfrmCadSenhaLiberacao.GerarRelatorio;
begin
  UClassSenhaLiberacao.AbrirQueryImpressaoCartao(DMSenhaLiberacao.fdqryLISTA_LIB_SENHASEN_LIB_ID.AsInteger);
  DMSenhaLiberacao.frxrprtCARTAO_SENHA.ShowReport();
end;

end.
