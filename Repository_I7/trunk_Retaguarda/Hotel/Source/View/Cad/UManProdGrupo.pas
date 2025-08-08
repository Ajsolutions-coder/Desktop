unit UManProdGrupo;

interface

uses
  System.SysUtils, Winapi.Windows, Winapi.Messages, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer, cxTextEdit, cxDBEdit,
  Vcl.StdCtrls,
  Vcl.ComCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  Vcl.ExtDlgs, cxCheckBox, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  JvDBControls;

type
  TFrmManProdGrupo = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtPGRU_DESCRICAO: TcxDBTextEdit;
    dbedtPGRU_ID: TcxDBTextEdit;
    dlgPictureGrupo: TOpenPictureDialog;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtPGRU_ORDEMEnter(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManProdGrupo: TFrmManProdGrupo;
  vOrdemAnt: Integer;

implementation

{$R *.dfm}

uses UDMProdGrupo, UClassProdGrupo, UClassGlobal;

procedure TFrmManProdGrupo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Grupo de Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProdGrupo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdGrupo.fdqryTB_GRUPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdGrupo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os produtos de outra empresa - VERIFIQUE!');
    //.......................................................................................................


    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Grupo de Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProdGrupo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdGrupo.fdqryTB_GRUPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdGrupo.edtPGRU_ORDEMEnter(Sender: TObject);
begin
  inherited;
  vOrdemAnt := DMProdGrupo.fdqryTB_GRUPOPGRU_ORDEM.AsInteger;
end;

procedure TFrmManProdGrupo.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Prod_Grupo';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_PROD_GRUPO', 'pgru_empresa');

    UClassProdGrupo.IniciarCadastro(Acao, ParametroAbertura);

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtPGRU_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdGrupo.fdqryTB_GRUPO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TFrmManProdGrupo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtPGRU_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPGRU_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
