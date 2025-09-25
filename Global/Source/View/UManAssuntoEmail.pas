unit UManAssuntoEmail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxGridLevel, dxLayoutContainer, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit,
  Vcl.StdCtrls, cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxDBEdit, cxMemo, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Buttons;

type
  TFrmManAssuntoEmail = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    lbl12: TLabel;
    dbedtMAIL_ASSUNTO: TcxDBTextEdit;
    dbedtMAIL_ID: TcxDBTextEdit;
    dbcbbMAIL_STATUS: TJvDBComboBox;
    Label3: TLabel;
    dbedtMAIL_TABELA_DESC: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    dbmmoMAIL_MENSAGEM: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManAssuntoEmail: TFrmManAssuntoEmail;

implementation

{$R *.dfm}

uses UDMAssuntoEmail, UClassGlobal, UClassAssuntoEmail;

{ TFrmManAssuntoEmail }

procedure TFrmManAssuntoEmail.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Assunto de E-mail?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassAssuntoEmail.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAssuntoEmail.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Assunto de E-mail?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassAssuntoEmail.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL), mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TFrmManAssuntoEmail.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.Active) then
  begin
    UClassAssuntoEmail.FinalizarCadastro('CAN', Acao);
  end;
end;

procedure TFrmManAssuntoEmail.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassAssuntoEmail.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMAssuntoEmail.fdqryTB_ASSUNTO_EMAILMAIL_ID.AsInteger;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtMAIL_ASSUNTO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManAssuntoEmail.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ASSUNTO', dbedtMAIL_ASSUNTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtMAIL_ASSUNTO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
