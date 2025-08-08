unit UCadNumeracaoControleComanda;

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
  TFrmCadNumeracaoControleComanda = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1NCC_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NCC_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NCC_VALOR_UM_INI: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NCC_VALOR_UM_FIM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NCC_VALOR_DOIS_INI: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NCC_VALOR_DOIS_FIM: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadNumeracaoControleComanda: TFrmCadNumeracaoControleComanda;

implementation

{$R *.dfm}

uses UDMNumeracaoControleComanda, UClassRegistroUtilizado,
  UClassNumeracaoControleComanda, UClassGlobal, UFrmManNumeracaoControleComanda;

procedure TFrmCadNumeracaoControleComanda.AbrirFormularioManutencao;
begin
  if (DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

//  if (vAcaoManutencao = 'I') then
//  begin
//    if (UClassNumeracaoControleComanda.VerificarDataNumeracao(UClassGlobal.getDate)) then
//    begin
//      MessageDlg('Já existe numeração definida para esta data!', mtWarning, [mbOK], 0);
//      Exit;
//    end
//  end;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'MARCA PRODUTO', DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('MARCA PRODUTO', DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_ID.AsInteger;
    FrmManNumeracaoControleComanda := TFrmManNumeracaoControleComanda.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManNumeracaoControleComanda.ShowModal;
  finally
    FrmManNumeracaoControleComanda.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('MARCA PRODUTO', DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDANCC_ID.AsString);
  end;
  //DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.Refresh;
  UClassNumeracaoControleComanda.FecharQueryLista;
  UClassNumeracaoControleComanda.AbrirQueryLista;
  edtFiltro.SetFocus;
end;

procedure TFrmCadNumeracaoControleComanda.btnAlterarClick(Sender: TObject);
begin
  inherited;
   AbrirFormularioManutencao;
end;

procedure TFrmCadNumeracaoControleComanda.btnExcluirClick(Sender: TObject);
begin
  inherited;
   AbrirFormularioManutencao;
end;

procedure TFrmCadNumeracaoControleComanda.btnIncluirClick(Sender: TObject);
begin
  inherited;
   AbrirFormularioManutencao;
end;

procedure TFrmCadNumeracaoControleComanda.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNumeracaoControleComanda.chkTodaPartePropertiesChange(
  Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadNumeracaoControleComanda.edtFiltroPropertiesChange(
  Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'pmar_descricao';
    1: vCampo := 'pmar_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassNumeracaoControleComanda.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadNumeracaoControleComanda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassNumeracaoControleComanda.FecharQueryLista();
  //DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.SQL.Text := SqlPadrao;
  DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.SQL.Text := SqlPadrao;
  FrmCadNumeracaoControleComanda.Release;
  FrmCadNumeracaoControleComanda := nil;
end;

procedure TFrmCadNumeracaoControleComanda.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_NumeracaoControleComanda';
  inherited;

  Self.Height := 500;
  Self.Width := 719;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  // Guarda Sql Query
  SqlPadrao := DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassNumeracaoControleComanda.FecharQueryLista;
  UClassNumeracaoControleComanda.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
