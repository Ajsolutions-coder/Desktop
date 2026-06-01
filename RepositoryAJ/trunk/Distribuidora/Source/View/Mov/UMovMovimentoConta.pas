unit UMovMovimentoConta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxTL, cxTLdxBarBuiltInMenu,
  cxInplaceContainer, cxTLData, cxDBTL, cxImageComboBox, dxGDIPlusClasses,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses, UMovPadrao,
  cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit;

type
  TFrmMovMovimentoConta = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_CR: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovMovimentoConta: TFrmMovMovimentoConta;

implementation

{$R *.dfm}

uses UClassMovimentoConta, UDMMovimentoConta, UFtrMovimentoConta,
  UClassRegistroUtilizado, UManMovimentoConta, UDMBase, UClassGlobal;

procedure TFrmMovMovimentoConta.AbrirFormularioManutencao;
begin
  if (DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'MOVIMENTO CONTA', DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTAMOV_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('MOVIMENTO CONTA', DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTAMOV_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTAMOV_ID.AsInteger;
    FrmManMovimentoConta := TFrmManMovimentoConta.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManMovimentoConta.ShowModal;
  finally
    FrmManMovimentoConta.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('MOVIMENTO CONTA', DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTAMOV_ID.AsString);
  end;
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovMovimentoConta.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoConta.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoConta.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoConta.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrMovimentoConta.ShowModal;
end;

procedure TFrmMovMovimentoConta.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_MOVIMENTO_CONTA', 'mov_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovMovimentoConta.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoConta.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassMovimentoConta.FecharQueryLista();
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Text := SqlPadrao;
end;

procedure TFrmMovMovimentoConta.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Movimento_Conta';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrMovimentoConta, FrmFtrMovimentoConta);
  // Abrir a Query que apresenta os dados no GRID
  UClassMovimentoConta.FecharQueryLista;
  UClassMovimentoConta.AbrirQueryLista();
  cxgrdcadastro.SetFocus;

end;

end.
