unit UManLocalEmbarqueExterior;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxMaskEdit, cxDBEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, UDMCidade;

type
  TfrmManLocalEmbarqueExterior = class(TFrmManPadrao)
    grpDados: TGroupBox;
    Label1: TLabel;
    dbedtLEM_ID: TcxDBTextEdit;
    Label21: TLabel;
    Label3: TLabel;
    dbedtLEM_LOCALEMBARQUE: TcxDBTextEdit;
    dbcbbLEM_ESTADO: TcxDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManLocalEmbarqueExterior: TfrmManLocalEmbarqueExterior;

implementation

uses
  UDMLocalEmbarqueExterior, UClassGlobal, UClassLocalEmbarqueExterior, UDMAuditoria;

{$R *.dfm}

procedure TfrmManLocalEmbarqueExterior.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar a '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+'?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassLocalEmbarqueExterior.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManLocalEmbarqueExterior.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Local de Embarque?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassLocalEmbarqueExterior.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManLocalEmbarqueExterior.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManLocalEmbarqueExterior.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassLocalEmbarqueExterior.IniciarCadastro(Acao, ParametroAbertura);
    if (Acao = 'I') then
      dbcbbLEM_ESTADO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManLocalEmbarqueExterior.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ESTADO', dbcbbLEM_ESTADO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbLEM_ESTADO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'LOCAL EMBARQUE', dbedtLEM_LOCALEMBARQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtLEM_LOCALEMBARQUE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
