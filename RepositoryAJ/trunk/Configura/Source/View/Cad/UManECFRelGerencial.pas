unit UManECFRelGerencial;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManECFRelGerencial = class(TFrmManPadrao)
    lblCodigo: TLabel;
    dbedtECFR_ECF: TcxDBTextEdit;
    dbedtECFR_INDICE: TcxDBTextEdit;
    lbl1: TLabel;
    dbedtECFR_DESCRICAO: TcxDBTextEdit;
    lblDescricao: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManECFRelGerencial: TfrmManECFRelGerencial;

implementation

uses
  UClassGlobal, UDMECF, UClassECFRelGerencial;

{$R *.dfm}

procedure TfrmManECFRelGerencial.AjustarControlesTela;
begin
  pnlDados.Enabled            := True;
  pgcManutencao.ActivePage    := tsDadosPrincipais;
end;

procedure TfrmManECFRelGerencial.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Relatório Gerencial?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassECFRelGerencial.FinalizarCadastro('CAN', Acao, False);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF_REL_GERENCIAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECFRelGerencial.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Relatório Gerencial?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassECFRelGerencial.FinalizarCadastro('CON', Acao, (Acao = 'I'));
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF_REL_GERENCIAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECFRelGerencial.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassECFRelGerencial.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtECFR_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF_FORMA_PGTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManECFRelGerencial.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICÃO', dbedtECFR_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtECFR_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
