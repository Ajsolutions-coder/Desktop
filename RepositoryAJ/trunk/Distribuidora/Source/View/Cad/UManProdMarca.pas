unit UManProdMarca;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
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
  cxCheckBox, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons,
  dxSkinWXI, dxUIAClasses;

type
  TFrmManProdMarca = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtPMAR_DESCRICAO: TcxDBTextEdit;
    dbedtPMAR_ID: TcxDBTextEdit;
    chckPMAR_APLICA_AJUSTE: TcxDBCheckBox;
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
  FrmManProdMarca: TFrmManProdMarca;

implementation

{$R *.dfm}

uses UDMProdMarca, UClassGlobal, UClassProdMarca;

{ TFrmManProdMarca }


procedure TFrmManProdMarca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Marca de Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProdMarca.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdMarca.fdqryTB_MARCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdMarca.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os produtos de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Marca de Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProdMarca.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdMarca.fdqryTB_MARCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdMarca.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Prod_Marca';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_PROD_MARCA', 'pmar_empresa');

    UClassProdMarca.IniciarCadastro(Acao, ParametroAbertura);

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtPMAR_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdMarca.fdqryTB_MARCA), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TFrmManProdMarca.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtPMAR_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPMAR_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
