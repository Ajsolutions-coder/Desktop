unit UManSolicitaLicenca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxButtons;

type
  TFrmManSolicitaLicenca = class(TFrmManPadrao)
    edtChaveAtivacao: TEdit;
    Label6: TLabel;
    Label1: TLabel;
    Label11: TLabel;
    Label8: TLabel;
    Label12: TLabel;
    edtDataInicio: TJvDateEdit;
    edtDataTermino: TJvDateEdit;
    edtDiasUso: TEdit;
    btnNovaChave: TBitBtn;
    btngerar: TBitBtn;
    edtContraChave: TMemo;
    edtCNPJ: TEdit;
    Label2: TLabel;
    procedure btnNovaChaveClick(Sender: TObject);
    procedure btngerarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos() : Boolean;
  public
    { Public declarations }
  end;

var
  FrmManSolicitaLicenca: TFrmManSolicitaLicenca;

implementation

{$R *.dfm}

uses UClassAtivacao, UClassGlobal;

procedure TFrmManSolicitaLicenca.btnFecharClick(Sender: TObject);
begin
  inherited;
  Application.Terminate;
end;

procedure TFrmManSolicitaLicenca.btngerarClick(Sender: TObject);
var
  rChave : TChaveAtivacao;
begin
  inherited;
  if ValidarCampos then
  begin
    {Ler a chave descriptografada}
    rChave := UClassAtivacao.LerCodigoAtivacao(edtContraChave.Text);
    rChave.Chave := Trim(edtCNPJ.Text);

    if (Trim(rChave.Estacao) <> Trim(edtChaveAtivacao.Text)) then
    begin
      ShowMessage('CONTRA CHAVE INVÁLIDA: SERIAL NÃO CORRESPONDENTE - VERIFIQUE!');
      Exit;
    end;

    if (Trim(rChave.Cliente) <> Trim(edtCNPJ.Text)) then
    begin
      ShowMessage('CONTRA CHAVE INVÁLIDA: CNPJ INFORMADO NÃO CORRESPONDENTE - VERIFIQUE!');
      Exit;
    end;

    if (rChave.DataInicio < UClassGlobal.getDate) then
    begin
      ShowMessage('CONTRA CHAVE INVÁLIDA: DATA DE INÍCIO INFORMADA MENOR QUE DATA ATUAL - VERIFIQUE!');
      Exit;
    end;

    if (rChave.DataTermino <= UClassGlobal.getDate) then
    begin
      ShowMessage('CONTRA CHAVE INVÁLIDA: LICENÇA COM VALIDADE EXPIRADA - VERIFIQUE!');
      Exit;
    end;

    if (UClassAtivacao.GravaChave(rChave)) then
      ShowMessage('SOFTWARE ATIVADO COM SUCESSO!')
    else
      ShowMessage('ATIVAÇÃO NÃO PÔDE SER REALIZADA!');

    Application.Terminate;
  end;
end;

procedure TFrmManSolicitaLicenca.btnNovaChaveClick(Sender: TObject);
begin
  inherited;
  if ((Length(edtCNPJ.Text) > 14) or (edtCNPJ.Text = EmptyStr)) then
  begin
    ShowMessage('DIGITE CORRETAMENTE O CNPJ DO CLIENTE! ');
    edtCNPJ.SetFocus;
    Exit;
  end
  else
  begin
    edtChaveAtivacao.Text := UClassAtivacao.SysHDSerialNumber('C:');
    edtContraChave.SetFocus;
  end;
end;

procedure TFrmManSolicitaLicenca.FormShow(Sender: TObject);
begin
  inherited;
  btnFechar.Visible := True;
  btnFechar.Enabled := True;
end;

function TFrmManSolicitaLicenca.ValidarCampos : Boolean;
begin
  Result := True;

  if ((Length(edtCNPJ.Text) > 14) or (edtCNPJ.Text = EmptyStr)) then
  begin
    ShowMessage('DIGITE CORRETAMENTE O CNPJ DO CLIENTE - 14 DÍGITOS! ');
    edtCNPJ.SetFocus;
    Result := False;
    Exit;
  end;

  if ((edtChaveAtivacao.Text = EmptyStr) or (edtCNPJ.Text = EmptyStr) or (edtContraChave.Text = EmptyStr)) then
  begin
    ShowMessage('PREENCHA CORRETAMENTE TODOS OS CAMPOS SOLICITADOS! ');
    Result := False;
    Exit;
  end;
end;

end.
