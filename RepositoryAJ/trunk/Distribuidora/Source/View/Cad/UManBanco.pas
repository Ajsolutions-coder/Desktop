unit UManBanco;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,

  cxContainer, cxTextEdit, cxDBEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TFrmManBanco = class(TFrmManPadrao)
    grpEndereco: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label5: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label18: TLabel;
    dbedtBCO_ENDERECO: TcxDBTextEdit;
    dbedtBCO_COMPLEMENTO: TcxDBTextEdit;
    dbedtBCO_NUMERO: TcxDBTextEdit;
    dbedtBCO_BAIRRO: TcxDBTextEdit;
    dbcbbBCO_CIDADE: TcxDBLookupComboBox;
    grpInformacoes: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    dbedtBCO_NOME_BANCO: TcxDBTextEdit;
    dbedtBCO_CODIGO_BANCO: TcxDBTextEdit;
    dbedtBCO_NOME_INSTITUICAO: TcxDBTextEdit;
    dbedtBCO_SITE: TcxDBTextEdit;
    Label4: TLabel;
    Label3: TLabel;
    dbedtBCO_IE: TcxDBTextEdit;
    edtUF: TcxTextEdit;
    dbedtBCO_CEP: TcxDBMaskEdit;
    dbedtBCO_CNPJ: TcxDBMaskEdit;
    procedure FormShow(Sender: TObject);
    procedure dbedtBCO_CODIGO_BANCOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCO_NOME_BANCOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCO_NOME_INSTITUICAOKeyPress(Sender: TObject; var Key: Char);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbBCO_CIDADEExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosCidade();
  public
    { Public declarations }
  end;

var
  FrmManBanco: TFrmManBanco;

implementation

{$R *.dfm}

uses UDMBanco, UClassGlobal, UClassBanco, UClassCidade;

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

procedure TFrmManBanco.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  edtUF.Clear;

  if (not (DMBanco.fdqryTB_BANCOBCO_CIDADE.AsInteger > 0)) then
    exit;
  try
    vCidade := UClassCidade.RetornarDadosCidade(DMBanco.fdqryTB_BANCOBCO_CIDADE.AsInteger, EmptyStr);
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      dbcbbBCO_CIDADE.SetFocus;
    end;

    edtUF.Text := vCidade.CidUF;

    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMBanco.fdqryTB_BANCOBCO_CEP.AsString = EmptyStr)then
      DMBanco.fdqryTB_BANCOBCO_CEP.AsString := vCidade.CidCep;
  finally
    FreeAndNil(vCidade);
  end;
end;

procedure TFrmManBanco.dbcbbBCO_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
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

    CarregarDadosCidade;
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
