unit UFrmManNumeracaoControleComanda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvToolEdit, JvDBControls, Vcl.Mask, JvExMask, JvBaseEdits, cxTextEdit,
  cxDBEdit;

type
  TFrmManNumeracaoControleComanda = class(TFrmManPadrao)
    lbl1: TLabel;
    dbedtPMAR_ID: TcxDBTextEdit;
    gpb1: TGroupBox;
    gpb2: TGroupBox;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtEmissao: TJvDBDateEdit;
    Dois_Ini: TcxDBTextEdit;
    Dois_Fim: TcxDBTextEdit;
    Um_Ini: TcxDBTextEdit;
    Um_Fim: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtEmissaoExit(Sender: TObject);

  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure PodeCancelarTudo();

  public
    { Public declarations }
  end;

var
  FrmManNumeracaoControleComanda: TFrmManNumeracaoControleComanda;

implementation

{$R *.dfm}

uses UDMNumeracaoControleComanda, UClassGlobal, UClassNumeracaoControleComanda;

procedure TFrmManNumeracaoControleComanda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Numeração Controle de Comandas?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNumeracaoControleComanda.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA), mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TFrmManNumeracaoControleComanda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os produtos de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Numeração Controle de Comandas?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNumeracaoControleComanda.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNumeracaoControleComanda.dbedtEmissaoExit(Sender: TObject);
begin
  inherited;
  if (Acao = 'I') then
  begin
    if (UClassNumeracaoControleComanda.VerificarDataNumeracao(dbedtEmissao.Date)) then
    begin
      MessageDlg('Já existe movimentação para esta data. Repetição proibida!', mtWarning, [mbOK], 0);
      PodeCancelarTudo;
      Exit;
    end
  end;
end;

procedure TFrmManNumeracaoControleComanda.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_NumeracaoControleComanda';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_NUMERACAO_CONTROLE_COMANDA', 'ncc_empresa');

    UClassNumeracaoControleComanda.IniciarCadastro(Acao, ParametroAbertura);

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtEmissao.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TFrmManNumeracaoControleComanda.PodeCancelarTudo;
begin
   UClassNumeracaoControleComanda.FinalizarCadastro('CAN', Acao);
   podeFechar := True;
   Self.Close;
end;

function TFrmManNumeracaoControleComanda.ValidarCampos(
  var mensagem: string): Boolean;
begin

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA DE EMISSÃO', dbedtEmissao.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEmissao.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, '1º NÚMERO DO BLOCO 01', Um_Ini.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Um_Ini.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, '2º NÚMERO DO BLOCO 01', Um_Fim.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Um_Fim.SetFocus;
    Result := False;
    Exit;
  end;
    
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, '1º NÚMERO DO BLOCO 02', Dois_Ini.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Dois_Ini.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, '2º NÚMERO DO BLOCO 01', Dois_Fim.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Dois_Fim.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
