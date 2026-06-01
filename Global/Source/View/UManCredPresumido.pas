unit UManCredPresumido;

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
  cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls, cxMemo, cxDBEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxCheckBox, cxMaskEdit,
  cxDropDownEdit, cxCalendar, JvExComCtrls, JvDateTimePicker,
  UClassCredPresumido, dxUIAClasses, Vcl.Buttons;

type
  TFrmManCredPresumido = class(TFrmManPadrao)
    Label1: TLabel;
    lbl38: TLabel;
    dbedtCRP_CODIGO: TcxDBTextEdit;
    dbcbbCRP_STATUS: TJvDBComboBox;
    grpObservacao: TGroupBox;
    dbmmoCRP_DESCRICAO: TcxDBMemo;
    grpDocs: TGroupBox;
    pnlLeft: TPanel;
    dbchkCRP_APROPRIA_DFE: TcxDBCheckBox;
    dbchkCRP_APROPRIA_EVENTO: TcxDBCheckBox;
    Panel1: TPanel;
    dbchkCRP_DEDUZ_CRED_PRES: TcxDBCheckBox;
    Panel2: TPanel;
    dbchkCRP_CBS: TcxDBCheckBox;
    dbchkCRP_IBS: TcxDBCheckBox;
    dbchkCRP_COND_SUSP: TcxDBCheckBox;
    dbedtCRP_DT_INSC: TcxDBDateEdit;
    Label2: TLabel;
    pnlIBSCBS: TPanel;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    dbedtCRP_INICIO_IBS: TcxDBDateEdit;
    Label4: TLabel;
    dbedtCRP_FIM_IBS: TcxDBDateEdit;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    dbedtCRP_INICIO_CBS: TcxDBDateEdit;
    dbedtCRP_FIM_CBS: TcxDBDateEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    vController: TCredPresController;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: String);
  public
    { Public declarations }
  end;

var
  FrmManCredPresumido: TFrmManCredPresumido;

implementation

{$R *.dfm}

uses UDMCredPresumido, UClassGlobal;

{ TFrmManCredPresumido }

procedure TFrmManCredPresumido.AjustarControleTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  dbedtCRP_CODIGO.Properties.ReadOnly := (Acao <> 'I');
  if (Acao = 'I') then
    dbedtCRP_CODIGO.SetFocus
  else
  if (Acao = 'A') then
    dbmmoCRP_DESCRICAO.SetFocus;
end;

procedure TFrmManCredPresumido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Crédito Presumido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    vController.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCredPresumido.fdqryTB_CRED_PRESUMIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCredPresumido.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Crédito Presumido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    ParametroAbertura.pString01 := DMCredPresumido.fdqryTB_CRED_PRESUMIDOCRP_CODIGO.AsString;
    vController.FinalizarCadastro('CON', Acao);

    ModalResult := mrOK;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCredPresumido.fdqryTB_CRED_PRESUMIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCredPresumido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(vController);
end;

procedure TFrmManCredPresumido.FormShow(Sender: TObject);
begin
  vController := TCredPresController.Create();
  vAction := 'act_Cad_Cred_Presumido';
  inherited;
  try
    vController.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pString01 := DMCredPresumido.fdqryTB_CRED_PRESUMIDOCRP_CODIGO.AsString;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCredPresumido.fdqryTB_CRED_PRESUMIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManCredPresumido.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO', DMCredPresumido.fdqryTB_CRED_PRESUMIDOCRP_CODIGO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCRP_CODIGO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', DMCredPresumido.fdqryTB_CRED_PRESUMIDOCRP_DESCRICAO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbmmoCRP_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := true;
end;

end.
