unit UManSituacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit, JvExStdCtrls,
  JvCombobox, JvDBCombobox, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxColorComboBox,
  cxDBColorComboBox, cxMemo, UClassSituacao, UClassGlobal, UGeradorRelatorio,
  UManPesquisaRelatorio, cxCheckBox, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxLayoutControl, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, dxSkinWXI, dxColorDialog,
  Vcl.Buttons, dxUIAClasses;

type
  TFrmManSituacao = class(TFrmManPadrao)
    grpObservacao: TGroupBox;
    dbmmoSIT_OBSERVACAO: TcxDBMemo;
    pnlTopo: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label21: TLabel;
    Label8: TLabel;
    dbedtSIT_ID: TcxDBTextEdit;
    dbedtSIT_DESCRICAO: TcxDBTextEdit;
    dbedtSIT_ARQUIVO_IMP: TJvDBComboEdit;
    edtRelatorio: TcxTextEdit;
    dbcbbSIT_STATUS: TJvDBComboBox;
    dbcbcSIT_COR: TcxDBColorComboBox;
    ColorDialog: TColorDialog;
    btnAlterarSubgrupo: TSpeedButton;
    pnl1: TPanel;
    pnl2: TPanel;
    grp1: TGroupBox;
    chckSIT_PEDIDO_COMPRA: TcxDBCheckBox;
    chckSIT_WHATSUP: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtSIT_ARQUIVO_IMPExit(Sender: TObject);
    procedure dbedtSIT_ARQUIVO_IMPButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAlterarSubgrupoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosRelatorio;
    procedure AjustarControleTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManSituacao: TFrmManSituacao;

implementation

{$R *.dfm}

uses UDMSituacao;

procedure TFrmManSituacao.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosRelatorio;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtSIT_DESCRICAO.SetFocus;
  end;
end;

procedure TFrmManSituacao.btnAlterarSubgrupoClick(Sender: TObject);
begin
  inherited;
  if ColorDialog.execute then
     begin
        DMSituacao.fdqryTB_SITUACAOSIT_COR.asString := ColorToString(colorDialog.Color)
     end;
end;

procedure TFrmManSituacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Situação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassSituacao.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSituacao.fdqryTB_SITUACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSituacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Situação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSituacao.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSituacao.fdqryTB_SITUACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSituacao.CarregarDadosRelatorio;
var
  vRel: TRelatorio;
begin
  if (DMSituacao.fdqryTB_SITUACAOSIT_ARQUIVO_IMP.AsString = EmptyStr) then
    Exit;
  vRel := UGeradorRelatorio.RetornarDadosRelatorio(DMSituacao.fdqryTB_SITUACAOSIT_ARQUIVO_IMP.AsString);
  try
    if (Acao = 'I') and (vRel.CDArquivo = EmptyStr) then
    begin
      MessageDlg('Impressão não encontrada, verifique!', mtWarning, [mbOk], 0);
      DMSituacao.fdqryTB_SITUACAOSIT_ARQUIVO_IMP.Clear;
      dbedtSIT_ARQUIVO_IMP.SetFocus;
      Exit;
    end;
    edtRelatorio.Text := vRel.Nome;
  finally
    FreeAndNil(vRel);
  end;

end;

procedure TFrmManSituacao.dbedtSIT_ARQUIVO_IMPButtonClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPesquisaRelatorio, FrmManPesquisaRelatorio);
  try
    if (FrmManPesquisaRelatorio.ShowModal = mrOk) then
    begin
      DMSituacao.fdqryTB_SITUACAOSIT_ARQUIVO_IMP.AsString := FrmManPesquisaRelatorio.vRelatorio;
      CarregarDadosRelatorio;
      dbedtSIT_ARQUIVO_IMP.SetFocus;
    end;
  finally
    FreeAndNil(FrmManPesquisaRelatorio);
  end;
end;

procedure TFrmManSituacao.dbedtSIT_ARQUIVO_IMPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRelatorio;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSituacao.fdqryTB_SITUACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSituacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMSituacao.fdqryTB_SITUACAO.Active) then
  begin
    UClassSituacao.FinalizarCadastro('CAN', Acao);
  end;
end;

procedure TFrmManSituacao.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Situacao';
  inherited;
  try
    UClassSituacao.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMSituacao.fdqryTB_SITUACAOSIT_ID.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSituacao.fdqryTB_SITUACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManSituacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtSIT_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtSIT_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
