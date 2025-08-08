unit UManTipoGuia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxControls, cxContainer, cxEdit, cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  cxButtons, Vcl.ExtCtrls;

type
  TfrmManTipoGuia = class(TFrmManPadrao)
    lbl11: TLabel;
    lbl21: TLabel;
    dbedtTPS_DESCRICAO: TcxDBTextEdit;
    dbedtTPS_ID: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManTipoGuia: TfrmManTipoGuia;

implementation

uses
  UClassGlobal, UClassDiversos, UDMDiversos;

{$R *.dfm}

procedure TfrmManTipoGuia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
        and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Tipo da Guia?', mtConfirmation, mbYesNo, 0) = mrNo))
    then
        Exit;

    UClassDiversos.FinalizarCadastroTipoGuia('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDiversos.fdqryTB_TIPO_GUIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTipoGuia.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try

    if (UClassDiversos.ExisteTipoGuia(DMDiversos.fdqryTB_TIPO_GUIATPS_DESCRICAO.AsString) > 0) then
      raise Exception.Create('Tipo de Guia já existe.');
    //.......................................................................................................
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir Tipo da Guia?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDiversos.FinalizarCadastroTipoGuia('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDiversos.fdqryTB_TIPO_GUIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTipoGuia.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassDiversos.IniciarCadastroTipoGuia(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtTPS_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDiversos.fdqryTB_TIPO_GUIA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;

end;

function TfrmManTipoGuia.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtTPS_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTPS_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
