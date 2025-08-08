unit UManLiberacaoSenha;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, UManPadrao, Vcl.StdCtrls,

  Vcl.ExtCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxButtons;

type
  TFrmManLiberacaoSenha = class(TFrmManPadrao)
    pnl1: TPanel;
    lblMensagem: TLabel;
    edtSenha: TEdit;
    lblMsg: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vUsuarioLiberacao, vSenhaId: Integer;
  end;

var
  FrmManLiberacaoSenha: TFrmManLiberacaoSenha;

implementation

{$R *.dfm}

uses UClassSenhaLiberacao;

procedure TFrmManLiberacaoSenha.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManLiberacaoSenha.btnConfirmarClick(Sender: TObject);
var
  objSenha : TSenhaConfiguracao;
begin
  inherited;
  try
    objSenha := UClassSenhaLiberacao.RetornarDadosSenha(edtSenha.Text);
    if (objSenha.SenStatus = 'I') then
    begin
      MessageBox(Handle, 'SENHA INATIVA!', '<<<   Liberação por Senha   >>>', MB_OK + MB_ICONSTOP);
      Exit;
    end
    else
    if (objSenha.SenId = 0) then
    begin
      MessageBox(Handle, 'SENHA NÃO ECONTRADA!', '<<<   Liberação por Senha   >>>', MB_OK + MB_ICONSTOP);
      Exit;
    end
    else
    begin
      vUsuarioLiberacao := objSenha.SenUsuario;
      vSenhaId          := objSenha.SenId;
      ModalResult := mrOk;
    end;
  finally
    FreeAndNil(objSenha);
  end;
end;

procedure TFrmManLiberacaoSenha.FormShow(Sender: TObject);
begin
  inherited;
  edtSenha.SetFocus;
end;

end.
