unit URelComissaoPorRecebimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  JvToolEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask,
  RDprint, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils, dxSkinsCore,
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
  dxSkinXmas2008Blue;

type
  TfrmRelComissaoPorRecebimento = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDtIniEmissaol: TJvDateEdit;
    edtDtFimEmissao: TJvDateEdit;
    pnl2: TPanel;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpRecebimento: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpOrdem: TGroupBox;
    cbbOrdem: TJvComboBox;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    btnGrafico: TBitBtn;
    grpMostrar: TGroupBox;
    cbbPorcentagem: TJvComboBox;
    lbl5: TLabel;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtDtIniEmissaolExit(Sender: TObject);
    procedure btnGraficoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure CarregarDadosVendedor();
    procedure PreencherFiltros;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelComissaoPorRecebimento: TfrmRelComissaoPorRecebimento;
  vTipo, vTitulo, vVendedor, vMostrar: string;
  vDataInicial, vDataFinal, vDtIniEmissao, vDtFimEmissao: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UClassVendedor, UDMVendedor, UManGrafico,
  UDMGrafico, UClassGrafico;

procedure TfrmRelComissaoPorRecebimento.btnGraficoClick(Sender: TObject);

begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      UClassVendedor.AbrirQueryRelComissaoVendedorPorRecebimento(cbbOrdem.ItemIndex, vTipo, vVendedor, vDtIniEmissao, vDtFimEmissao, vDataInicial, vDataFinal);

      if (DMVendedor.fdmComissaoRec.RecordCount > 0) then
      begin
        //Preparo a tabela do grafico
        UClassGrafico.Grafico_AbrirQuery;
        while not(DMVendedor.fdmComissaoRec.Eof) do
        begin
          UClassGrafico.Grafico_Acrescentar_Dados(DMVendedor.fdqryComissaoRecCR_VENDEDOR.AsString + ' - ' +
                                                  DMVendedor.fdqryComissaoRecCR_NOME_VENDEDOR.AsString,
                                                  0,
                                                  DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO.AsCurrency,
                                                  DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO.AsCurrency);
          DMVendedor.fdmComissaoRec.Next;
        end;

        try
          frmManGrafico := TfrmManGrafico.Create(Self, 'Comissão por Recebimento', vTitulo);
          frmManGrafico.ShowModal;
        finally
          frmManGrafico.Release;
        end;
      end
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      UClassVendedor.FecharQueryRelComissaoVendedorPorRecebimento;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoPorRecebimento.btnConfirmarClick(Sender: TObject);
//var
//  vAbertura: TParametro;
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      //Por acontecer um erro na comissão em versões anteriores tive que colocar esse processo aqui para dar certo
      //apartir da versão 37 o erro já estara corrigido no orçamento, daqui um tempo podemos retirar esse processo
      UClassVendedor.CorrigirComissao(vDtIniEmissao, vDtFimEmissao, vDataInicial, vDataFinal);
      //Filtrar os dados
      UClassVendedor.AbrirQueryRelComissaoVendedorPorRecebimento(cbbOrdem.ItemIndex, vTipo, vVendedor, vDtIniEmissao, vDtFimEmissao, vDataInicial, vDataFinal);
      if (DMVendedor.fdmComissaoRec.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      UClassVendedor.FecharQueryRelComissaoVendedorPorRecebimento;
      DMVendedor.frxComissaoRec.Terminated := True;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoPorRecebimento.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtCodigoVendedor.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelComissaoPorRecebimento.edtCodigoVendedorButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 835, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoPorRecebimento.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoPorRecebimento.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if (edtDataInicial.Date > 0) then
    edtDataFinal.Date := EndOfTheMonth(edtDataInicial.Date);
end;

procedure TfrmRelComissaoPorRecebimento.edtDtIniEmissaolExit(Sender: TObject);
begin
  inherited;
  if (edtDtIniEmissaol.Date > 0) then
    edtDtFimEmissao.Date := EndOfTheMonth(edtDtIniEmissaol.Date);
end;

procedure TfrmRelComissaoPorRecebimento.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F10) then
  begin
    btnGraficoClick(Sender);
    Exit;
  end;
end;

procedure TfrmRelComissaoPorRecebimento.FormShow(Sender: TObject);
begin
  inherited;
  cbbTipo.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelComissaoPorRecebimento.GerarRelatorio;
begin
  DMVendedor.fdmComissaoRec.Refresh;
  DMVendedor.frxComissaoRec.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                                         TGlobal.GetInstance.EmpEndereco + ', ' +
                                                         TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                         TGlobal.GetInstance.CidNome     + ' - ' +
                                                         TGlobal.GetInstance.EstSigla    + ' - ' +
                                                         TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                         TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
  DMVendedor.frxComissaoRec.variables['vDescFiltros'] := QuotedStr(vTitulo);
  DMVendedor.frxComissaoRec.variables['vTipo']        := QuotedStr(vTipo);
  DMVendedor.frxComissaoRec.variables['vPorcentagem'] := QuotedStr(vMostrar);
  DMVendedor.frxComissaoRec.ShowReport();
end;

procedure TfrmRelComissaoPorRecebimento.PreencherFiltros;
begin
  vVendedor      := EmptyStr;
  vTipo          := EmptyStr;
  vTitulo        := EmptyStr;
  vDataInicial   := 0;
  vDataFinal     := 0;
  vMostrar       := EmptyStr;

  vDtIniEmissao  := edtDtIniEmissaol.Date;
  vDtFimEmissao  := edtDtFimEmissao.Date;

  vDataInicial   := edtDataInicial.Date;
  vDataFinal     := edtDataFinal.Date;

  case (cbbTipo.ItemIndex) of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

  case (cbbPorcentagem.ItemIndex) of
    0 : vMostrar := 'N';
    1 : vMostrar := 'S';
  end;

  if ((edtDtIniEmissaol.Date > 0) and (edtDtFimEmissao.Date > 0))  then
    vTitulo := ('Emissão: ' + edtDtIniEmissaol.Text + ' até ' + edtDtFimEmissao.Text) + ' \ ';

  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date > 0))  then
    vTitulo := vTitulo + ('Recebimento: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := edtCodigoVendedor.Text;
    vTitulo := vTitulo + ' \ Representante: ' + edtNomeVendedor.Text;
  end;

end;

end.
