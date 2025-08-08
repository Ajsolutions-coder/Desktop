unit UFrmManLiberaAcao;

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
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.StdCtrls, Vcl.ExtCtrls, dxSkinsForm,
  cxImageComboBox, dxGDIPlusClasses, Vcl.Buttons, UClassGlobal, UClassPermissoesECF;

type
  TfrmManLiberaAcao = class(TForm)
    pnlPesquisa: TPanel;
    pnlControles: TPanel;
    btnSair: TBitBtn;
    pnlDadosPrincipais: TPanel;
    lblTipoAcao: TLabel;
    lblMensagem: TLabel;
    edtSenha: TEdit;
    lblMenuFiscal: TLabel;
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnSairClick(Sender: TObject);
    procedure edtSenhaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    function VerificaSeTemPermissao: Boolean;
    procedure MontaArquivoInicioDia();
  public
    { Public declarations }
    var
      pTipoLiberacao: string;
  end;

var
  frmManLiberaAcao: TfrmManLiberaAcao;
  vPodeFechar: Boolean;
  objPermissoes : TPermissoesECF;
  vTipoAcao: TParametro;
  vAbertura: TParametro;

implementation

{$R *.dfm}

uses UDMCupomFiscal, UClassCupomFiscal;

procedure TfrmManLiberaAcao.btnSairClick(Sender: TObject);
begin
  if (edtSenha.Text = EmptyStr) and
       (vTipoAcao.pString01 = 'Suprimento')
  then
  begin
    MessageDlg('Obrigatório informar suprimento.', mtError, [mbOK], 0);
    Exit;
  end;
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TfrmManLiberaAcao.edtSenhaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    if (lblMenuFiscal.Enabled) then
      UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Key := 0;
    Exit;
  end;
  // Confirmo o cancelamento
  if (Key = VK_RETURN) then
  begin
    try
      if (Trim(edtSenha.Text) = EmptyStr) then
      begin
        MessageDlg('Senha não pode ser vazia.', mtError, [mbOK], 0);
        edtSenha.SetFocus;
        Exit;
      end;
      //Retorno os dados da permissão se achei a senha
      objPermissoes := UClassPermissoesECF.RetornarDadosPermissoes('',edtSenha.Text);
      //Se a Permissão estiver inativa
      if (objPermissoes.PerStatus = 'I') then
      begin
        edtSenha.Clear;
        MessageDlg('Senha do Operador Inativa.', mtWarning, [mbOK], 0);
        Exit;
      end;
      //Se não achar nada
      if (objPermissoes.PerId = 0) then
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
        if (objPermissoes.PerId > 0) then
        begin
          edtSenha.Clear;
          MessageDlg(objPermissoes.PerNome + ', você não tem permissão para ' + vTipoAcao.pString01 + '.', mtError, [mbOK], 0);
          Exit;
        end
        else
          begin
            edtSenha.Clear;
            MessageDlg('Você não tem permissão para ' + vTipoAcao.pString01 + '.', mtError, [mbOK], 0);
            Exit;
          end;
    finally
      FreeAndNil(objPermissoes);
    end;
  end
  else
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    if (edtSenha.Text = EmptyStr) and
       (vTipoAcao.pString01 = 'Suprimento')
    then
    begin
      MessageDlg('Obrigatório informar suprimento.', mtError, [mbOK], 0);
      Exit;
    end;

    ModalResult := mrCancel;
    vPodeFechar := True;
  end;
end;

procedure TfrmManLiberaAcao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  //Monto arquivo inicio dia
  MontaArquivoInicioDia;
end;

procedure TfrmManLiberaAcao.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TfrmManLiberaAcao.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    key := #0;
end;

procedure TfrmManLiberaAcao.FormShow(Sender: TObject);
begin
  vPodeFechar := False;
  lblTipoAcao.Caption := vTipoAcao.pString01;

  if (vTipoAcao.pString01 = EmptyStr) then
  begin
    lblTipoAcao.Caption := pTipoLiberacao;
    vTipoAcao.pString01 := pTipoLiberacao;
  end;

  edtSenha.SetFocus;
  lblMenuFiscal.Enabled := (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency = 0);
end;

procedure TfrmManLiberaAcao.MontaArquivoInicioDia;
Var ArqTXT : String;
    TXT: TextFile;
begin
  if (vTipoAcao.pString01 = 'Suprimento') then
  begin
    //Gero o arquivo para saber se inicei o dia
    if (not(FileExists(ExtractFilePath(Application.ExeName) + '\ECF\DiaIniciado.TXT'))) then
    begin
      AssignFile(TXT,ExtractFilePath(Application.ExeName) + '\ECF\DiaIniciado.TXT');
      Rewrite(TXT); //abre o arquivo para escrita
      Writeln(TXT, DateToStr(DMCupomFiscal.ECFImpressora.DataMovimento)); //escreve no arquivo
      Closefile(TXT); //fecha o handle de arquivo
    end;
  end;
end ;

function TfrmManLiberaAcao.VerificaSeTemPermissao: Boolean;
begin
   if (vTipoAcao.pString01 = 'Abrir Gaveta') then
     Result := (objPermissoes.PerAbrirGaveta = 'S')
   else
   if (vTipoAcao.pString01 = 'Cancelar Item') then
     Result := (objPermissoes.PerCancelarItem = 'S')
   else
   if (vTipoAcao.pString01 = 'Cancelar Cupom') then
     Result := (objPermissoes.PerCancelarCupom = 'S')
   else
   if (vTipoAcao.pString01 = 'Desconto Item') then
     Result := (objPermissoes.PerDescontoItem = 'S')
   else
   if (vTipoAcao.pString01 = 'Desconto Cupom') then
     Result := (objPermissoes.PerDescontoCupom = 'S')
   else
   if (vTipoAcao.pString01 = 'Fechar o Caixa') then
     Result := (objPermissoes.PerFechamentoCaixa = 'S')
   else
   if (vTipoAcao.pString01 = 'Leitura X') then
     Result := (objPermissoes.PerLeituraX = 'S')
   else
   if (vTipoAcao.pString01 = 'Liberar Venda') then
     Result := (objPermissoes.PerLiberacaoVenda = 'S')
   else
   if (vTipoAcao.pString01 = 'Memoria Fiscal') then
     Result := (objPermissoes.PerMemoriaFiscal = 'S')
   else
   if (vTipoAcao.pString01 = 'Redução Z') then
     Result := (objPermissoes.PerReducaoZ = 'S')
   else
   if (vTipoAcao.pString01 = 'Sangria') then
     Result := (objPermissoes.PerSangria = 'S')
   else
   if (vTipoAcao.pString01 = 'Suprimento') then
     Result := (objPermissoes.PerSuprimento = 'S')
   else
   if (vTipoAcao.pString01 = 'Sair do Sistema') then
     Result := (objPermissoes.PerSairSistema = 'S');
end;

end.
