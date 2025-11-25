unit UFrmManTecladoComandaTouch;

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
  dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxMaskEdit, cxDropDownEdit, cxCalc, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits;

type
  TfrmManTecladoComandaTouch = class(TFrmManPadrao)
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
    btnDelete: TBitBtn;
    pnl9: TPanel;
    pnl6: TPanel;
    pnl7: TPanel;
    btnIncluir: TBitBtn;
    btnSair: TBitBtn;
    pnlTipoPreco: TPanel;
    pnl8: TPanel;
    lbl1: TLabel;
    edtComanda: TJvCalcEdit;
    lblComandaMesa: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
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
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioBalcaoTouch;
    procedure AbrirFormularioBalcaoVendedor;
    procedure AbrirFormularioBalcaoMesa;
  public
    { Public declarations }
    var
      pTipoVenda: string;
  end;

var
  frmManTecladoComandaTouch: TfrmManTecladoComandaTouch;
  vPodeFechar: Boolean;
  vAcaoTouch: string;
  vVenda, vMesa, vComanda, vVendedor: Integer;

implementation

uses
  UfrmManTecladoVendedorTouch, UFrmManBalcaoTouch, UClassOrcamento, UClassComanda, UFrmManMapaMesaTouch, UClassGlobal, UDMOrcamento, UfrmManPesoTouch, UfrmManTecladoMesaTouch, UFrmManBalcaoTouch15, UManOrcamento;

{$R *.dfm}

procedure TfrmManTecladoComandaTouch.AbrirFormularioBalcaoMesa;
begin
  try
    Application.CreateForm(TfrmManTecladoMesaTouch, frmManTecladoMesaTouch);
    if (frmManTecladoMesaTouch.ShowModal = mrOk) then
      vMesa := StrToInt(frmManTecladoMesaTouch.edtMesa.Text);
  finally
    frmManTecladoMesaTouch.Release;
  end;
end;

procedure TfrmManTecladoComandaTouch.AbrirFormularioBalcaoTouch;
begin

  ParametroAbertura.pInteger01 := vVenda;
  ParametroAbertura.pInteger02 := vMesa;
  ParametroAbertura.pInteger03 := vComanda;
  ParametroAbertura.pInteger04 := vVendedor;
  if ((DMOrcamento.fdqryTB_ECFECF_COMIDA_KG.AsString <> EmptyStr) and (pTipoVenda <> EmptyStr)) then
  begin
    ParametroAbertura.pString04 := DMOrcamento.fdqryTB_ECFECF_COMIDA_KG.AsString;
  end
  else
  begin
    ParametroAbertura.pString04 := EmptyStr;
    ParametroAbertura.pString05 := EmptyStr;
  end;

  if (DMOrcamento.fdqryTB_ECFECF_PERGUNTAR_LOCAL_VENDA.AsString = 'N') then
  begin
    try
      frmManBalcaoTouch15 := TfrmManBalcaoTouch15.Create(Self, vAcaoTouch, ParametroAbertura);
      frmManBalcaoTouch15.ShowModal;
    finally
      frmManBalcaoTouch15.Release;
    end;
  end
  else
  begin
    try
      frmManBalcaoTouch := TfrmManBalcaoTouch.Create(Self, vAcaoTouch, ParametroAbertura);
      frmManBalcaoTouch.ShowModal;
    finally
      frmManBalcaoTouch.Release;
    end;
  end;
end;

procedure TfrmManTecladoComandaTouch.AbrirFormularioBalcaoVendedor;
begin
  try
    Application.CreateForm(TfrmManTecladoVendedorTouch, frmManTecladoVendedorTouch);
    if (frmManTecladoVendedorTouch.ShowModal = mrOk) then
      vVendedor := StrToInt(frmManTecladoVendedorTouch.edtVendedor.Text);
  finally
    frmManTecladoVendedorTouch.Release;
  end;
end;

procedure TfrmManTecladoComandaTouch.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManTecladoComandaTouch.btnConfirmarClick(Sender: TObject);
var
  vObjComanda: TComanda;
begin
  inherited;
    //Se for venda sequencial
  if (pTipoVenda = 'ORCAMENTO') then
  begin
    if (edtComanda.Text = EmptyStr) then
    begin
      MessageDlg('Digite o número da Comanda.', mtError, [mbOK], 0);
      Exit;
    end;

    FrmManOrcamento.vNumComanda := edtComanda.Text;

    btnCancelarClick(Sender);
  end
  else
  begin
    if (DMOrcamento.fdqryTB_ECFECF_CONTROLA_COMANDA.AsString = 'N') then
    begin
      if (edtComanda.Text = EmptyStr) then
      begin
        MessageDlg('Digite o número da Comanda.', mtError, [mbOK], 0);
        Exit;
      end;

      vObjComanda := UClassComanda.RetornaDadosComanda(StrToInt(edtComanda.Text));
      try
        if (vObjComanda.ComNumero = 0) then
        begin
          MessageDlg('Número da Comanda não encontrado. Verifique.', mtError, [mbOK], 0);
          edtComanda.Clear;
        end
        else
        begin
          //Pego o número da comanda digitada
          vComanda := StrToInt(edtComanda.Text);

          //Verifico se existe a comanda digitada
          vVenda := UClassOrcamento.VerificaSeExisteComanda(StrToInt(edtComanda.Text));
          if vVenda > 0 then
            vAcaoTouch := 'A'
          else
            vAcaoTouch := 'I';

          if (DMOrcamento.fdqryTB_ECFECF_CONTROLA_MESA.AsString = 'S') then
          begin
            //Abro teclado para o vendedor
            AbrirFormularioBalcaoMesa;
          end;

          if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') then
          begin
            //Abro teclado para o vendedor
            AbrirFormularioBalcaoVendedor;

            //Abro tela de venda do balcão
            if (vVendedor > 0) then
              AbrirFormularioBalcaoTouch;
          end
          else
            AbrirFormularioBalcaoTouch;

          edtComanda.Clear;

          //Se o mapa de comandas que chamou fecha a tela do touch
          if Assigned(frmManMapaMesaTouch) then
            btnCancelarClick(Sender);
        end;
      finally
        FreeAndNil(vObjComanda);
      end;
    end
    else
    begin
      ParametroAbertura.pInteger01 := 0;
      ParametroAbertura.pInteger02 := 0;
      ParametroAbertura.pInteger03 := TGlobal.GetInstance.proximoID('TB_COMANDA');
      ParametroAbertura.pInteger04 := 1;

      if (DMOrcamento.fdqryTB_ECFECF_PERGUNTAR_LOCAL_VENDA.AsString = 'N') then
      begin
        try
          frmManBalcaoTouch15 := TfrmManBalcaoTouch15.Create(Self, 'I', ParametroAbertura);
          frmManBalcaoTouch15.ShowModal;
          keybd_event(VK_ESCAPE, 0, 0, 0);
        finally
          frmManBalcaoTouch15.Release;
        end;
      end
      else
      begin
        try
          frmManBalcaoTouch := TfrmManBalcaoTouch.Create(Self, 'I', ParametroAbertura);
          frmManBalcaoTouch.ShowModal;
          keybd_event(VK_ESCAPE, 0, 0, 0);
        finally
          frmManBalcaoTouch.Release;
        end;
      end;
    end;
  end;
end;

procedure TfrmManTecladoComandaTouch.btnDeleteClick(Sender: TObject);
var
  vTm: Integer;
begin
  inherited;
  vTm := Length(edtComanda.Text) - 1;
  if (vTm >= 0) then
    edtComanda.Text := Copy(edtComanda.Text, 1, vTm);
end;

procedure TfrmManTecladoComandaTouch.btnIncluirClick(Sender: TObject);
begin
  inherited;
  btnConfirmarClick(Sender);
end;

procedure TfrmManTecladoComandaTouch.btnNum0Click(Sender: TObject);
begin
  inherited;
  edtComanda.Text := edtComanda.Text + '0';
end;

procedure TfrmManTecladoComandaTouch.btnNum1Click(Sender: TObject);
begin
  inherited;
  edtComanda.Text := edtComanda.Text + '1';
end;

procedure TfrmManTecladoComandaTouch.btnNum2Click(Sender: TObject);
begin
  inherited;
  edtComanda.Text := edtComanda.Text + '2';
end;

procedure TfrmManTecladoComandaTouch.btnNum3Click(Sender: TObject);
begin
  inherited;
  edtComanda.Text := edtComanda.Text + '3';
end;

procedure TfrmManTecladoComandaTouch.btnNum4Click(Sender: TObject);
begin
  inherited;
  edtComanda.Text := edtComanda.Text + '4';
end;

procedure TfrmManTecladoComandaTouch.btnNum5Click(Sender: TObject);
begin
  inherited;
  edtComanda.Text := edtComanda.Text + '5';
end;

procedure TfrmManTecladoComandaTouch.btnNum6Click(Sender: TObject);
begin
  inherited;
  edtComanda.Text := edtComanda.Text + '6';
end;

procedure TfrmManTecladoComandaTouch.btnNum7Click(Sender: TObject);
begin
  inherited;
  edtComanda.Text := edtComanda.Text + '7';
end;

procedure TfrmManTecladoComandaTouch.btnNum8Click(Sender: TObject);
begin
  inherited;
  edtComanda.Text := edtComanda.Text + '8';
end;

procedure TfrmManTecladoComandaTouch.btnNum9Click(Sender: TObject);
begin
  inherited;
  edtComanda.Text := edtComanda.Text + '9';
end;

procedure TfrmManTecladoComandaTouch.btnSairClick(Sender: TObject);
begin
  inherited;
  btnCancelarClick(Sender);
end;

procedure TfrmManTecladoComandaTouch.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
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

procedure TfrmManTecladoComandaTouch.FormShow(Sender: TObject);
begin
  inherited;
  Self.Height := 477;
  Self.Width := 729;
  //Abro as configurações
  UClassOrcamento.CarregarConfiguracaoECF;
  //Se for venda sequencial
  if DMOrcamento.fdqryTB_ECFECF_CONTROLA_COMANDA.AsString = 'S' then
    btnConfirmarClick(Sender);
  //Se for comida a kh
  if (pTipoVenda = 'COMIDA KILO') then
    pnlTipoPreco.Caption := '* Preço Praticado: ' + FormatCurr('##,##0.00', ParametroAbertura.pCurrency01)
  else
    pnlTipoPreco.Caption := '';
end;

end.































