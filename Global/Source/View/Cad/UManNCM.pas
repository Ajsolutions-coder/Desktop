unit UManNCM;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,

  cxContainer,
  JvDBControls, cxTextEdit, cxDBEdit,
  JvDBCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, JvExStdCtrls, JvCombobox, JvExMask, JvToolEdit, JvBaseEdits,
  cxStyles, cxClasses, Vcl.AppEvnts, Vcl.Buttons,
  Vcl.ExtCtrls, cxDataStorage, cxNavigator,
  Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxImageComboBox,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, Vcl.Mask, ACBrBase, ACBrEnterTab, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons, dxSkinWXI, dxUIAClasses;

type
  TFrmManNCM = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtNCM_DESCRICAO: TcxDBTextEdit;
    dbedtNCM_CODIGO: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    dbedtNCM_ALIQ_NAC: TJvDBCalcEdit;
    dbedtNCM_ALIQ_IMP: TJvDBCalcEdit;
    Label26: TLabel;
    dbcbbNCM_GENERO: TJvDBComboBox;
    edtNCM_ALIQ_EST: TJvDBCalcEdit;
    Label5: TLabel;
    edtNCM_ALIQ_MUN: TJvDBCalcEdit;
    Label6: TLabel;
    cxstylCor4: TcxStyle;
    Label21: TLabel;
    dbcbbNCM_STATUS: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtNCM_CODIGOExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManNCM: TFrmManNCM;
  vAcaoTrib: string;

implementation

{$R *.dfm}

uses UDMNcm, UClassGlobal, UClassNCM;

{ TFrmManNCM }


procedure TFrmManNCM.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no NCM?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNCM.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCM.fdqryTB_NCM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCM.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o NCM?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNCM.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCM.fdqryTB_NCM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCM.dbedtNCM_CODIGOExit(Sender: TObject);
begin
  inherited;
  if (dbedtNCM_CODIGO.Text <> EmptyStr) then
    DMNCM.fdqryTB_NCMNCM_GENERO.AsString := Copy(dbedtNCM_CODIGO.Text, 01, 02);
end;

procedure TFrmManNCM.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNCM.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtNCM_CODIGO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCM.fdqryTB_NCM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManNCM.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO', dbedtNCM_CODIGO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNCM_CODIGO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtNCM_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNCM_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
