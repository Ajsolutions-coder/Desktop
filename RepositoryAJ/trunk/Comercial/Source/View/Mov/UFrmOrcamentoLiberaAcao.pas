unit UFrmOrcamentoLiberaAcao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.StdCtrls,
  Vcl.ExtCtrls, dxSkinsForm, Vcl.ImgList, cxImageComboBox, dxGDIPlusClasses,
  Vcl.Buttons, UClassGlobal, cxContainer, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, cxTextEdit, cxMemo,
  JvExExtCtrls, JvShape;

type
  TFrmOrcamentoLiberaAcao = class(TForm)
    pnlPesquisa: TPanel;
    pnlControles: TPanel;
    btnSair: TBitBtn;
    pnlDadosPrincipais: TPanel;
    pnlAcao: TPanel;
    jvshp1: TJvShape;
    lblTipoAcao: TLabel;
    pnlSenha: TPanel;
    jvshp3: TJvShape;
    lblMensagem: TLabel;
    edtSenha: TEdit;
    pnlMotivo: TPanel;
    jvshp2: TJvShape;
    lbl1: TLabel;
    edtMotivo: TMemo;
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnSairClick(Sender: TObject);
    procedure edtSenhaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtMotivoChange(Sender: TObject);
    procedure edtMotivoKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    function VerificaSeTemPermissao: Boolean;
  public
    { Public declarations }
  end;

var
  FrmOrcamentoLiberaAcao: TFrmOrcamentoLiberaAcao;
  vPodeFechar: Boolean;
  vTipoAcao: TParametro;

implementation

{$R *.dfm}

uses UClassOrcamento, UDMOrcamento;

procedure TFrmOrcamentoLiberaAcao.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmOrcamentoLiberaAcao.edtMotivoChange(Sender: TObject);
begin
  if (Trim(edtMotivo.Text) = EmptyStr) then
    edtSenha.Enabled := False
  else
    edtSenha.Enabled := True;
end;

procedure TFrmOrcamentoLiberaAcao.edtMotivoKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    key := #0;
end;

procedure TFrmOrcamentoLiberaAcao.edtSenhaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // Confirmo o cancelamento
  if (Key = VK_RETURN) then
  begin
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
      if ((vTipoAcao.pString01 = 'Cancelar Orçamento') or
          (vTipoAcao.pString01 = 'Cancelar Venda'))
      then
        UClassOrcamento.PreencerDadosCancelamento(DMOrcamento.fdqryTB_PERMISSOES_ECFUSU_NOME.AsString,
                                                  edtMotivo.Text);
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
  end
  else
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end;
end;

procedure TFrmOrcamentoLiberaAcao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  UClassOrcamento.FecharQueryPermissoes();
end;

procedure TFrmOrcamentoLiberaAcao.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmOrcamentoLiberaAcao.FormShow(Sender: TObject);
begin
  vPodeFechar := False;
  lblTipoAcao.Caption := vTipoAcao.pString01;

  if ((vTipoAcao.pString01 = 'Cancelar Orçamento') or
      (vTipoAcao.pString01 = 'Cancelar Venda'))
  then
  begin
    edtMotivo.SetFocus;
    edtSenha.Enabled := False;
    edtMotivo.Clear;
  end
  else
  begin
    edtSenha.SetFocus;
    pnlMotivo.Visible := False;
    Self.Height := 300;
  end;
end;

function TFrmOrcamentoLiberaAcao.VerificaSeTemPermissao: Boolean;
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
   if ((vTipoAcao.pString01 = 'Cancelar Venda') or (vTipoAcao.pString01 = 'Cancelar Faturamento')) then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_CANCELAR_CUPOM.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Desconto Item') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Desconto no Item') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Alt. Preco Item') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_ALTERAR_PRECO.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Desconto Cupom') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_DESCONTO_CUPOM.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Desconto Venda') then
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
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_LIBERAR_LIMITE.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Liberar Venda') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_LIBERAR_VENDA.AsString = 'S')
   else
   if (vTipoAcao.pString01 = 'Filtrar Orçamento') then
     Result := (DMOrcamento.fdqryTB_PERMISSOES_ECFPER_FILTRAR_VENDA.AsString = 'S')
end;

end.
