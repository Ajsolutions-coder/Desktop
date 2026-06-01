unit UManIndOperacao;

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
  cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxMemo, JvExStdCtrls, JvCombobox,
  JvDBCombobox,
  UClassIndOperacao, dxUIAClasses, Vcl.Buttons;

type
  TFrmManIndOperacao = class(TFrmManPadrao)
    Label1: TLabel;
    lbl38: TLabel;
    Label2: TLabel;
    dbedtIND_CODIGO: TcxDBTextEdit;
    dbcbbIND_STATUS: TJvDBComboBox;
    grpObservacao: TGroupBox;
    dbmmoIND_CARACT_FORNEC: TcxDBMemo;
    dbedtIND_DT_PUBLICACAO: TcxDBDateEdit;
    Label3: TLabel;
    dbedtIND_DT_INICIO: TcxDBDateEdit;
    Label4: TLabel;
    dbedtIND_DT_FIM: TcxDBDateEdit;
    GroupBox1: TGroupBox;
    dbmmoIND_LOCAL_OPERACAO: TcxDBMemo;
    GroupBox2: TGroupBox;
    dbmmoIND_LOCAL_FORNEC: TcxDBMemo;
    Label5: TLabel;
    dbedtIND_DISP_LEGAL: TcxDBTextEdit;
    Label6: TLabel;
    dbedtIND_NOME: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    vController: TIndOperacaoController;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: String);
  public
    { Public declarations }
  end;

var
  FrmManIndOperacao: TFrmManIndOperacao;

implementation

{$R *.dfm}

uses UDMIndOperacao, UClassGlobal;

{ TFrmManIndOperacao }

procedure TFrmManIndOperacao.AjustarControleTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  dbedtIND_CODIGO.Properties.ReadOnly := (Acao <> 'I');
  if (Acao = 'I') then
    dbedtIND_CODIGO.SetFocus
  else
  if (Acao = 'A') then
    dbedtIND_NOME.SetFocus;
end;


procedure TFrmManIndOperacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
      and (MessageDlg('Deseja cancelar ' + iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Indicador Operação?', mtConfirmation, mbYesNo, 0) = mrNo))
    then
        Exit;

    vController.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMIndOperacao.fdqryTB_IND_OPERACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TFrmManIndOperacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Indicador Operação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    ParametroAbertura.pString01 := DMIndOperacao.fdqryTB_IND_OPERACAOIND_CODIGO.AsString;
    vController.FinalizarCadastro('CON', Acao);

    ModalResult := mrOK;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMIndOperacao.fdqryTB_IND_OPERACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManIndOperacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(vController);
end;

procedure TFrmManIndOperacao.FormShow(Sender: TObject);
begin
  vController := TIndOperacaoController.Create();
  vAction := 'act_Cad_Ind_Operacao';
  inherited;
  try
    vController.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pString01 := DMIndOperacao.fdqryTB_IND_OPERACAOIND_CODIGO.AsString;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMIndOperacao.fdqryTB_IND_OPERACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManIndOperacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO', DMIndOperacao.fdqryTB_IND_OPERACAOIND_CODIGO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtIND_CODIGO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', DMIndOperacao.fdqryTB_IND_OPERACAOIND_NOME.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtIND_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  Result := true;
end;

end.
