unit UManCST;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxImage, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  dxLayoutLookAndFeels, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, Vcl.StdCtrls,
  cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls, cxDBEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxCheckBox, UClassCST, dxUIAClasses,
  Vcl.Buttons;

type
  TFrmManCST = class(TFrmManPadrao)
    Label1: TLabel;
    Label5: TLabel;
    dbedtCST_CODIGO: TcxDBTextEdit;
    dbedtCST_DESCRICAO: TcxDBTextEdit;
    lbl38: TLabel;
    dbcbbCST_STATUS: TJvDBComboBox;
    GroupBox1: TGroupBox;
    pnlLeft: TPanel;
    dbchkCST_EXIGE_TRIBUTACAO: TcxDBCheckBox;
    dbchkCST_REDUCAO_BC: TcxDBCheckBox;
    dbchkCST_REDUCAO_ALIQUOTA: TcxDBCheckBox;
    dbchkCST_TRANSFERENCIA_CREDITO: TcxDBCheckBox;
    Panel1: TPanel;
    dbchkCST_MONOFASICA: TcxDBCheckBox;
    dbchkCST_CPRES_IBS_ZFM: TcxDBCheckBox;
    dbchkCST_AJUSTE_CREDITO: TcxDBCheckBox;
    dbchkCST_DIFERIMENTO: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    vController: TCSTController;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: String);
  public
    { Public declarations }
  end;

var
  FrmManCST: TFrmManCST;

implementation

{$R *.dfm}

uses UDMCST, UClassGlobal;

procedure TFrmManCST.AjustarControleTela(pSituacao: String);
begin
  dbedtCST_CODIGO.Properties.ReadOnly := (Acao <> 'I');
  if (Acao = 'I') then
    dbedtCST_CODIGO.SetFocus
  else
  if (Acao = 'A') then
    dbedtCST_DESCRICAO.SetFocus;
end;

procedure TFrmManCST.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no CST?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    vController.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCST.fdqryTB_CST), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCST.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir CST?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    ParametroAbertura.pString01 := DMCST.fdqryTB_CSTCST_CODIGO.AsString;
    vController.FinalizarCadastro('CON', Acao);
    ModalResult := mrOK;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCST.fdqryTB_CST), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCST.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMCST.fdqryTB_CST.Active) then
  begin
    vController.FinalizarCadastro('CAN', Acao);
  end;
  FreeAndNil(vController);
end;

procedure TFrmManCST.FormShow(Sender: TObject);
begin
  vController := TCSTController.Create();
  vAction := 'act_Cad_CST';
  inherited;
  try
    vController.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pString01 := DMCST.fdqryTB_CSTCST_CODIGO.AsString;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCST.fdqryTB_CST), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManCST.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO', DMCST.fdqryTB_CSTCST_CODIGO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCST_CODIGO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', DMCST.fdqryTB_CSTCST_DESCRICAO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCST_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := true;
end;

end.
