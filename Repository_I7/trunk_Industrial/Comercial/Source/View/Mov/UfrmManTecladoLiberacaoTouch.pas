unit UfrmManTecladoLiberacaoTouch;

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
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, UClassGlobal;

type
  TfrmManTecladoLiberacaoTouch = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl5: TPanel;
    btnNum7: TBitBtn;
    btnNum8: TBitBtn;
    btnNum9: TBitBtn;
    pnl2: TPanel;
    btnNum4: TBitBtn;
    btnNum5: TBitBtn;
    btnNum6: TBitBtn;
    pnl3: TPanel;
    btnNum1: TBitBtn;
    btnNum2: TBitBtn;
    btnNum3: TBitBtn;
    pnl4: TPanel;
    btnNum0: TBitBtn;
    btnSair: TBitBtn;
    btnDelete: TBitBtn;
    pnl6: TPanel;
    lbl1: TLabel;
    btnIncluir: TBitBtn;
    edtSenha: TEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnNum0Click(Sender: TObject);
    procedure btnNum1Click(Sender: TObject);
    procedure btnNum2Click(Sender: TObject);
    procedure btnNum3Click(Sender: TObject);
    procedure btnNum4Click(Sender: TObject);
    procedure btnNum5Click(Sender: TObject);
    procedure btnNum6Click(Sender: TObject);
    procedure btnNum7Click(Sender: TObject);
    procedure btnNum8Click(Sender: TObject);
    procedure btnNum9Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function VerificaSeTemPermissao: Boolean;
  public
    { Public declarations }
    vTipoAcao: TParametro;
  end;

var
  frmManTecladoLiberacaoTouch: TfrmManTecladoLiberacaoTouch;
  vPodeFechar: Boolean;

implementation

uses
  UClassMesa, UDMOrcamento, UClassOrcamento;

{$R *.dfm}

procedure TfrmManTecladoLiberacaoTouch.btnCancelarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrCancel;
end;

procedure TfrmManTecladoLiberacaoTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrOk;
end;

procedure TfrmManTecladoLiberacaoTouch.btnDeleteClick(Sender: TObject);
var
  vTm: Integer;
begin
  inherited;
  vTm := Length(edtSenha.Text) - 1;
  if (vTm >= 0) then
    edtSenha.Text := Copy(edtSenha.Text, 1, vTm);
end;

procedure TfrmManTecladoLiberacaoTouch.btnIncluirClick(Sender: TObject);
var
  vMesa: TMesa;
begin
  inherited;

  if (edtSenha.Text = EmptyStr) then
  begin
    MessageDlg('Digite a senha.', mtError, [mbOK], 0);
    Exit;
  end;

  //Retorno os dados da permissão se achei a senha
  UClassOrcamento.AbrirQueryPermissoes(edtSenha.Text);

  //Se a Permissão estiver inativa
  if (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_STATUS.AsString = 'I') then
  begin
    edtSenha.Clear;
    MessageDlg('Senha do Operador Inativa.', mtWarning, [mbOK], 0);
    Exit;
  end;

  //Se não achar nada
  if (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_ID.AsInteger = 0) then
  begin
    edtSenha.Clear;
    MessageDlg('Permissão não encontrada.', mtError, [mbOK], 0);
    Exit;
  end;

  //Verifico as permissões da senha digitada
  if (VerificaSeTemPermissao = True) then
  begin
    //Tem permissão
    ModalResult := mrOk;
    vPodeFechar := True;
  end
  else
  //Não tem permissão ou não achei nada
  if (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_ID.AsInteger > 0) then
  begin
    edtSenha.Clear;
    MessageDlg(DMOrcamento.fdqryTB_PERMISSOES_ECFUSU_NOME.AsString + ', você não tem permissão para ' + vTipoAcao.pString01 + '.', mtError, [mbOK], 0);
    Exit;
  end
  else
  begin
    edtSenha.Clear;
    MessageDlg('Você não tem permissão para ' + vTipoAcao.pString01 + '.', mtError, [mbOK], 0);
    Exit;
  end;

//  vMesa := UClassMesa.RetornaDadosMesa(StrToInt(edtSenha.Text));
//  try
//    if (vMesa.MesId = 0) then
//    begin
//      MessageDlg('Número da Mesa não encontrado. Verifique.', mtError, [mbOK], 0);
//      edtSenha.Clear;
//    end
//    else
//      btnConfirmarClick(Sender);
//  finally
//    FreeAndNil(vMesa);
//  end;
end;

procedure TfrmManTecladoLiberacaoTouch.btnNum0Click(Sender: TObject);
begin
  inherited;
  edtSenha.Text := edtSenha.Text + '0';
end;

procedure TfrmManTecladoLiberacaoTouch.btnNum1Click(Sender: TObject);
begin
  inherited;
  edtSenha.Text := edtSenha.Text + '1';
end;

procedure TfrmManTecladoLiberacaoTouch.btnNum2Click(Sender: TObject);
begin
  inherited;
  edtSenha.Text := edtSenha.Text + '2';
end;

procedure TfrmManTecladoLiberacaoTouch.btnNum3Click(Sender: TObject);
begin
  inherited;
  edtSenha.Text := edtSenha.Text + '3';
end;

procedure TfrmManTecladoLiberacaoTouch.btnNum4Click(Sender: TObject);
begin
  inherited;
  edtSenha.Text := edtSenha.Text + '4';
end;

procedure TfrmManTecladoLiberacaoTouch.btnNum5Click(Sender: TObject);
begin
  inherited;
  edtSenha.Text := edtSenha.Text + '5';
end;

procedure TfrmManTecladoLiberacaoTouch.btnNum6Click(Sender: TObject);
begin
  inherited;
  edtSenha.Text := edtSenha.Text + '6';
end;

procedure TfrmManTecladoLiberacaoTouch.btnNum7Click(Sender: TObject);
begin
  inherited;
  edtSenha.Text := edtSenha.Text + '7';
end;

procedure TfrmManTecladoLiberacaoTouch.btnNum8Click(Sender: TObject);
begin
  inherited;
  edtSenha.Text := edtSenha.Text + '8';
end;

procedure TfrmManTecladoLiberacaoTouch.btnNum9Click(Sender: TObject);
begin
  inherited;
  edtSenha.Text := edtSenha.Text + '9';
end;

procedure TfrmManTecladoLiberacaoTouch.btnSairClick(Sender: TObject);
begin
  inherited;
  btnCancelarClick(Sender);
end;

procedure TfrmManTecladoLiberacaoTouch.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  CanClose := vPodeFechar;
end;

procedure TfrmManTecladoLiberacaoTouch.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_NUMPAD0) then
  begin
    btnNum0Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD1) then
  begin
    btnNum1Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD2) then
  begin
    btnNum2Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD3) then
  begin
    btnNum3Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD4) then
  begin
    btnNum4Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD5) then
  begin
    btnNum5Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD6) then
  begin
    btnNum6Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD7) then
  begin
    btnNum7Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD8) then
  begin
    btnNum8Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD9) then
  begin
    btnNum9Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_DELETE) then
  begin
    btnDeleteClick(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_RETURN) then
  begin
    btnIncluirClick(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    btnSairClick(Sender);
    Key := 0;
    Exit;
  end
end;

procedure TfrmManTecladoLiberacaoTouch.FormShow(Sender: TObject);
begin
  inherited;
  vPodeFechar := False;
end;

function TfrmManTecladoLiberacaoTouch.VerificaSeTemPermissao: Boolean;
begin
   if (vTipoAcao.pString01 = 'Abrir Gaveta') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_ABRIR_GAVETA.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Cancelar Item') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_CANCELAR_ITEM.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Cancelar Orçamento') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_CANCELAR_CUPOM.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Cancelar Venda') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_CANCELAR_CUPOM.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Desconto Item') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Alt. Preco Item') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Desconto Cupom') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_DESCONTO_CUPOM.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Fechar o Caixa') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_FECHAMENTO_CAIXA.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Leitura X') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_LEITURA_X.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Memoria Fiscal') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_MEMORIA_FISCAL.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Redução Z') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_REDUCAO_Z.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Sangria') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_SANGRIA.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Suprimento') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_SUPRIMENTO.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Sair do Sistema') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_SAIR_SISTEMA.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Libera Limite') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_LIBERAR_VENDA.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Liberar Venda') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_LIBERAR_VENDA.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Filtrar Orçamento') then
     Result := True;
end;

end.
