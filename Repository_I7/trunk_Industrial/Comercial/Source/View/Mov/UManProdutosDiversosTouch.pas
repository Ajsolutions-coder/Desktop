unit UManProdutosDiversosTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, JvBaseEdits, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, UClassProduto, system.IniFiles;

type
  TfrmManProdutosDiversosTouch = class(TFrmManPadrao)
    pnlFundo: TPanel;
    pnl9: TPanel;
    pnlLeitor: TPanel;
    lbl1: TLabel;
    pnlProduto: TPanel;
    pnlTeclado: TPanel;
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
    imgProduto: TImage;
    edtProduto: TEdit;
    btnViagem: TBitBtn;
    btnBalcão: TBitBtn;
    lblDescricaoProduto: TLabel;
    btnFinalizar: TBitBtn;
    btnEnter: TBitBtn;
    rbProduto: TRadioButton;
    rbCardapio: TRadioButton;
    procedure FormShow(Sender: TObject);
    procedure btnNum7Click(Sender: TObject);
    procedure btnNum0Click(Sender: TObject);
    procedure btnNum1Click(Sender: TObject);
    procedure btnNum2Click(Sender: TObject);
    procedure btnNum3Click(Sender: TObject);
    procedure btnNum4Click(Sender: TObject);
    procedure btnNum5Click(Sender: TObject);
    procedure btnNum6Click(Sender: TObject);
    procedure btnNum8Click(Sender: TObject);
    procedure btnNum9Click(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure edtProdutoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnFiltrarEnter(Sender: TObject);
    procedure btnViagemClick(Sender: TObject);
    procedure btnBalcãoClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFinalizarClick(Sender: TObject);
    procedure edtProdutoDblClick(Sender: TObject);
    procedure btnEnterClick(Sender: TObject);
    procedure rbProdutoClick(Sender: TObject);
    procedure rbCardapioClick(Sender: TObject);
  private
    { Private declarations }
    procedure ProcurarProduto();
    procedure PodeIncluirProduto(pLocalVenda: string);
    procedure AbrirConsultaProduto();

    procedure SalvarConfiguracao();
    procedure CarregarConfiguracao();

  public
    { Public declarations }
  end;

var
  frmManProdutosDiversosTouch: TfrmManProdutosDiversosTouch;
  vObjProduto: TProduto;
  vSemFoto, vProdutoDigitado, vBalanca: string;

implementation

uses
  UClassGlobal, UClassOrcamento, UDMOrcamento, UntPesquisar, UDMProduto;

{$R *.dfm}

procedure TfrmManProdutosDiversosTouch.AbrirConsultaProduto;
begin
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 960, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        ProcurarProduto;
      end
      else
        edtProduto.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProdutosDiversosTouch.btnBalcãoClick(Sender: TObject);
begin
  inherited;
  PodeIncluirProduto('B');
end;

procedure TfrmManProdutosDiversosTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
    PodeIncluirProduto('V')
  else
  begin
    if (DMOrcamento.fdqryTB_ECFECF_PERGUNTAR_LOCAL_VENDA.AsString = 'N') then
      PodeIncluirProduto('B');
  end;

  if (btnFinalizar.Enabled = True) then
  begin
    SalvarConfiguracao;
    Self.Close;
  end;
end;

procedure TfrmManProdutosDiversosTouch.btnDeleteClick(Sender: TObject);
var
  vTm: Integer;
begin
  inherited;
  vTm := Length(edtProduto.Text) - 1;
  if (vTm >= 0) then
    edtProduto.Text := Copy(edtProduto.Text, 1, vTm);
end;

procedure TfrmManProdutosDiversosTouch.btnEnterClick(Sender: TObject);
begin
  inherited;
  if (Trim(edtProduto.Text) = EmptyStr) then
  begin
    AbrirConsultaProduto;
  end
  else
    ProcurarProduto;
end;

procedure TfrmManProdutosDiversosTouch.btnFiltrarEnter(Sender: TObject);
begin
  inherited;
  if (edtProduto.Text = EmptyStr) then
    edtProduto.SetFocus;
end;

procedure TfrmManProdutosDiversosTouch.btnFinalizarClick(Sender: TObject);
begin
  inherited;
  btnConfirmarClick(Sender);
end;

procedure TfrmManProdutosDiversosTouch.btnNum0Click(Sender: TObject);
begin
  inherited;
  edtProduto.Text := edtProduto.Text + '0';
end;

procedure TfrmManProdutosDiversosTouch.btnNum1Click(Sender: TObject);
begin
  inherited;
  edtProduto.Text := edtProduto.Text + '1';
end;

procedure TfrmManProdutosDiversosTouch.btnNum2Click(Sender: TObject);
begin
  inherited;
  edtProduto.Text := edtProduto.Text + '2';
end;

procedure TfrmManProdutosDiversosTouch.btnNum3Click(Sender: TObject);
begin
  inherited;
  edtProduto.Text := edtProduto.Text + '3';
end;

procedure TfrmManProdutosDiversosTouch.btnNum4Click(Sender: TObject);
begin
  inherited;
  edtProduto.Text := edtProduto.Text + '4';
end;

procedure TfrmManProdutosDiversosTouch.btnNum5Click(Sender: TObject);
begin
  inherited;
  edtProduto.Text := edtProduto.Text + '5';
end;

procedure TfrmManProdutosDiversosTouch.btnNum6Click(Sender: TObject);
begin
  inherited;
  edtProduto.Text := edtProduto.Text + '6';
end;

procedure TfrmManProdutosDiversosTouch.btnNum7Click(Sender: TObject);
begin
  inherited;
  edtProduto.Text := edtProduto.Text + '7';
end;

procedure TfrmManProdutosDiversosTouch.btnNum8Click(Sender: TObject);
begin
  inherited;
  edtProduto.Text := edtProduto.Text + '8';
end;

procedure TfrmManProdutosDiversosTouch.btnNum9Click(Sender: TObject);
begin
  inherited;
  edtProduto.Text := edtProduto.Text + '9';
end;

procedure TfrmManProdutosDiversosTouch.btnViagemClick(Sender: TObject);
begin
  inherited;
  PodeIncluirProduto('V');
end;

procedure TfrmManProdutosDiversosTouch.CarregarConfiguracao;
var
  ini: TIniFile;
  vArquivo: String;
  vProduto: Boolean;
begin
  vArquivo := ExtractFilePath(Application.ExeName) + 'ConfgDiversosTouch.ini';
  ini := TIniFile.Create(vArquivo);
  try
      vProduto := Ini.ReadBool('CONF', 'PRODUTO', vProduto);
  finally
    ini.Free;
  end;

  if (vProduto = True) then
    rbProduto.Checked := True
  else
    rbCardapio.Checked := True;
end;

procedure TfrmManProdutosDiversosTouch.edtProdutoDblClick(Sender: TObject);
begin
  inherited;
  if (Trim(edtProduto.Text) = EmptyStr) then
  begin
    AbrirConsultaProduto;
  end
  else
    ProcurarProduto;
end;

procedure TfrmManProdutosDiversosTouch.edtProdutoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    if (Trim(edtProduto.Text) = EmptyStr) then
    begin
      AbrirConsultaProduto;
    end
    else
      ProcurarProduto;
  end;
end;

procedure TfrmManProdutosDiversosTouch.FormShow(Sender: TObject);
var
  vArquivo: string;
begin
  inherited;
  edtProduto.SetFocus;
  btnViagem.Enabled := False;
  btnBalcão.Enabled := False;
  //Carrega imagem sem foto
  vSemFoto := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '/SemFoto.Jpg';

  vArquivo := ExtractFilePath(Application.ExeName) + 'ConfgDiversosTouch.ini';

  if FileExists(vArquivo) then
    CarregarConfiguracao;

  if (DMOrcamento.fdqryTB_ECFECF_PERGUNTAR_LOCAL_VENDA.AsString = 'N') then
  begin
    btnViagem.Visible := False;
    btnBalcão.Visible := False;
  end;

  vBalanca := EmptyStr;
end;

procedure TfrmManProdutosDiversosTouch.PodeIncluirProduto(pLocalVenda: string);
begin
  if (vBalanca = EmptyStr) then
    vObjProduto.PrdQtdeEstoque := 1;

  UClassOrcamento.IncluirOrcamentoItem(vObjProduto, vObjProduto.PrdQtdeEstoque, vProdutoDigitado, pLocalVenda);
  // Imprimir Item do Cupom na Tela
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
  // Calcular valor orçamento
  UClassOrcamento.CalcularOrcamento;
  //Retorna os controles para digitação
  lblDescricaoProduto.Caption := EmptyStr;
  imgProduto.Picture := nil;
  btnViagem.Enabled := False;
  btnBalcão.Enabled := False;
  btnFinalizar.Enabled := True;
  edtProduto.SetFocus;
end;

procedure TfrmManProdutosDiversosTouch.ProcurarProduto;
var
  vArqImagem, vCodigoRetorno: String;
  vCodigoProduto, vCodigo: Integer;
  vobjProdCodBarras: TProdutoCodBarras;
  vValorBalanca, vQtde: Currency;
  pCodigo: string;
begin
  if (edtProduto.Text = EmptyStr) then
    Exit;

  vCodigoRetorno := EmptyStr;
  vCodigoProduto := 0;
  vCodigo := 0;
  vBalanca := EmptyStr;
  vQtde := 0;

  vProdutoDigitado := Trim(edtProduto.Text);
  vCodigoProduto := StrToIntDef(edtProduto.Text, 0);

  // Verifica se EAN é de Etiqueta de balança
  if (Length(vProdutoDigitado) >= 13) and (Copy(vProdutoDigitado, 01, 01) = DMOrcamento.fdqryTB_ECFECF_BAL_CODIGO.AsString) then
  begin
    pCodigo := Copy(vProdutoDigitado,
                      DMOrcamento.fdqryTB_ECFECF_BAL_INICIO.AsInteger,
                      DMOrcamento.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger);
    vValorBalanca := (StrToCurr(Copy(vProdutoDigitado, 8, 5)) / 100);
    vCodigoProduto := UClassProduto.RetonarProdutoCodBalanca(pCodigo);

    vBalanca := 'BALANCA';
  end;

  if (rbProduto.Checked = true) then
  begin
    if (vCodigoProduto > 0) then
    begin
      vObjProduto := UClassProduto.RetornarDadosProduto(vCodigoProduto);

      if (vObjProduto.PrdID = 0) then
      begin
        vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(IntToStr(vCodigoProduto));

        if (vobjProdCodBarras.PrdcProduto > 0) then
          vObjProduto := UClassProduto.RetornarDadosProduto(vobjProdCodBarras.PrdcProduto);
      end;
    end
    else
    begin
      vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Trim(edtProduto.Text));
      vCodigoProduto := vobjProdCodBarras.PrdcProduto;
      vObjProduto := UClassProduto.RetornarDadosProduto(vCodigoProduto)
    end;
  end
  else
    vObjProduto := UClassProduto.RetornarDadosProduto(vCodigoProduto);

  if (vObjProduto.PrdStatus = 'I') then
  begin
    MessageDlg('Produto inativo.', mtWarning, [mbOK], 0);
    edtProduto.Clear;
    Exit;
  end;

  if (vObjProduto.PrdID > 0) then
  begin
    if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
    begin
      btnViagem.Enabled := False;
      btnBalcão.Enabled := False;
      btnFinalizar.Enabled := True;
    end
    else
    begin
      if (DMOrcamento.fdqryTB_ECFECF_PERGUNTAR_LOCAL_VENDA.AsString = 'N') then
      begin
        btnFinalizar.Enabled := True;
      end
      else
      begin
        btnViagem.Enabled := True;
        btnBalcão.Enabled := True;
        btnFinalizar.Enabled := False;
      end;
    end;

    if (vBalanca = 'BALANCA') then
    begin
      //Aqui pego a quantidade que veio da etiqueta da balança
      vQtde := StrToFloat(FormatFloat('###,##0.00000', (vValorBalanca / vObjProduto.PrdPrecoVenda)));
      vObjProduto.PrdQtdeEstoque := vQtde;
    end;

    lblDescricaoProduto.Caption := vObjProduto.PrdDescricao;
    vProdutoDigitado := IntToStr(vObjProduto.PrdID);

    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  vObjProduto.PrdFoto;

    if FileExists(vArqImagem) then
      imgProduto.Picture.LoadFromFile(vArqImagem)
    else
      imgProduto.Picture.LoadFromFile(vSemFoto);
  end
  else
  begin
    lblDescricaoProduto.Caption := 'PRODUTO NÃO ENCONTRADO';
    imgProduto.Picture.LoadFromFile(vSemFoto);
  end;
  edtProduto.Clear;
  edtProduto.SetFocus;

  if ((DMOrcamento.fdqryTB_ECFECF_PERGUNTAR_LOCAL_VENDA.AsString = 'N') or (vBalanca = 'BALANCA')) then
    btnConfirmar.Click;
end;

procedure TfrmManProdutosDiversosTouch.rbCardapioClick(Sender: TObject);
begin
  inherited;
  edtProduto.SetFocus;
end;

procedure TfrmManProdutosDiversosTouch.rbProdutoClick(Sender: TObject);
begin
  inherited;
  edtProduto.SetFocus;
end;

procedure TfrmManProdutosDiversosTouch.SalvarConfiguracao;
var
  vArquivo, vcaminhoPasta: string;
  ini : TIniFile;
begin
  vArquivo := ExtractFilePath(Application.ExeName) + 'ConfgDiversosTouch.ini';
  try
    Ini := TIniFile.Create(vArquivo);
    Ini.WriteBool('CONF', 'PRODUTO', rbProduto.Checked);
  finally
    Ini.Free;
  end;
end;

end.
