unit UManBanco;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,

  cxContainer, cxTextEdit, cxDBEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmManBanco = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtBCO_NOME_BANCO: TcxDBTextEdit;
    dbedtBCO_CODIGO_BANCO: TcxDBTextEdit;
    Label3: TLabel;
    dbedtBCO_NOME_INSTITUICAO: TcxDBTextEdit;
    dbedtBCO_SITE: TcxDBTextEdit;
    Label4: TLabel;
    procedure FormShow(Sender: TObject);
    procedure dbedtBCO_CODIGO_BANCOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCO_NOME_BANCOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCO_NOME_INSTITUICAOKeyPress(Sender: TObject; var Key: Char);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManBanco: TFrmManBanco;

implementation

{$R *.dfm}

uses UDMBanco, UClassGlobal, UClassBanco;

{ TFrmManBanco }

procedure TFrmManBanco.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Banco?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassBanco.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBanco.fdqryTB_BANCO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBanco.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Banco?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBanco.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBanco.fdqryTB_BANCO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBanco.dbedtBCO_CODIGO_BANCOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManBanco.dbedtBCO_NOME_BANCOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManBanco.dbedtBCO_NOME_INSTITUICAOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManBanco.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBanco.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtBCO_CODIGO_BANCO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBanco.fdqryTB_BANCO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManBanco.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO BANCO', dbedtBCO_NOME_BANCO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBCO_NOME_BANCO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtBCO_NOME_BANCO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBCO_NOME_BANCO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
