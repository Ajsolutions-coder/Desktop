unit UManLocalPreparo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit,
  cxDBEdit, UClassLocalPreparo, UClassGlobal, UDMLocalPreparo, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, UPesquisarImpressoras, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue;

type
  TFrmManLocalPreparo = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    lbl37: TLabel;
    dbedtLOC_DESCRICAO: TcxDBTextEdit;
    dbedtLOC_ID: TcxDBTextEdit;
    dbcbbLOC_STATUS: TJvDBComboBox;
    Label3: TLabel;
    dbedtLOC_IMPRESSORA: TJvDBComboEdit;
    dbcbbLOC_MODELO: TJvDBComboBox;
    lbl6: TLabel;
    Label4: TLabel;
    dbcbbLOC_MOSTRAR_IMPRESSORA: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtLOC_IMPRESSORAButtonClick(Sender: TObject);

  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManLocalPreparo: TFrmManLocalPreparo;

implementation

{$R *.dfm}

procedure TFrmManLocalPreparo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Local de Preparo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassLocalPreparo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLocalPrepraro.fdqryTB_LOCAL_PREPARO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManLocalPreparo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Local Preparo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassLocalPreparo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLocalPrepraro.fdqryTB_LOCAL_PREPARO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManLocalPreparo.dbedtLOC_IMPRESSORAButtonClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmPesquisarImpressoras, FrmPesquisarImpressoras);
  try
    if (FrmPesquisarImpressoras.ShowModal = mrOk) then
      DMLocalPrepraro.fdqryTB_LOCAL_PREPAROLOC_IMPRESSORA.AsString := FrmPesquisarImpressoras.fdmtbImpressorasIMP_NOME.AsString;
  finally
    FreeAndNil(FrmPesquisarImpressoras);
  end;
end;

procedure TFrmManLocalPreparo.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassLocalPreparo.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbLOC_STATUS.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLocalPrepraro.fdqryTB_LOCAL_PREPARO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TFrmManLocalPreparo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtLOC_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtLOC_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
