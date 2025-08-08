unit UCadBoletoConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridCustomPopupMenu, Vcl.AppEvnts,
  cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.Buttons, Vcl.ExtCtrls,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSFillPatterns, dxPSEdgePatterns,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxPSCore, dxPScxCommon,
  Vcl.Menus, cxCustomData, cxFilter, cxData, dxPSCompsProvider,
  dxPSPDFExportCore, dxPSPDFExport, System.ImageList, Vcl.ImgList,
  cxGridPopupMenu, ACBrBase, ACBrEnterTab, cxGridLevel, Vcl.StdCtrls, cxButtons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  cxProgressBar;

type
  TFrmCadBoletoConf = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1BOLC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_BANCO_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_CEDENTE_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_CEDENTE_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_CEDENTE_CONVENIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_CARTEIRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_PADRAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CONTA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadBoletoConf: TFrmCadBoletoConf;

implementation

{$R *.dfm}

uses UDMBoleto, UClassGlobal, UClassBoleto, UClassRegistroUtilizado,
  UManBoletoConf;

procedure TFrmCadBoletoConf.AbrirFormularioManutencao;
begin
  if (DMBoleto.fdqryLISTA_BOLETO_CONF.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'BOLETO CONF', DMBoleto.fdqryLISTA_BOLETO_CONFBOLC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('BOLETO CONF', DMBoleto.fdqryLISTA_BOLETO_CONFBOLC_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMBoleto.fdqryLISTA_BOLETO_CONFBOLC_ID.AsInteger;
    FrmManBoletoConf := TFrmManBoletoConf.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBoletoConf.ShowModal;
  finally
    FrmManBoletoConf.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('BOLETO CONF', DMBoleto.fdqryLISTA_BOLETO_CONFBOLC_ID.AsString);
  end;
  DMBoleto.fdqryLISTA_BOLETO_CONF.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmCadBoletoConf.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadBoletoConf.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadBoletoConf.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadBoletoConf.btnSairClick(Sender: TObject);
begin
//  inherited;
//  keybd_event(27, 0, KEYEVENTF_EXTENDEDKEY, 0);
//  keybd_event(27, 0, KEYEVENTF_KEYUP, 0);
  Self.Close;
end;

procedure TFrmCadBoletoConf.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadBoletoConf.FormShow(Sender: TObject);
var
  Permissao: TPermissao;
begin
  vAction:='act_Mov_Boleto';

  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdCadastroDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

  edtFiltro.SetFocus;

  if (not(TGlobal.GetInstance.UsuarioSistema) and not(TGlobal.GetInstance.Demo)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
    btnIncluir.Enabled := (Permissao.pIncluir = 'S');
    btnExcluir.Enabled := (Permissao.pExcluir = 'S');
    btnAlterar.Enabled := (Permissao.pAlterar = 'S');
    btnCancelar.Enabled := (Permissao.pCancelar = 'S');
  end;

  Self.BringToFront;
  SetForegroundWindow(Handle);

  // Guarda Sql Query
  SqlPadrao := DMBoleto.fdqryLISTA_BOLETO_CONF.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassBoleto.FecharQueryConf;
  UClassBoleto.AbrirQueryConf();
end;

end.
