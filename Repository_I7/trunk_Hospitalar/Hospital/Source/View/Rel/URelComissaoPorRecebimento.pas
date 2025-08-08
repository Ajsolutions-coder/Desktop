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
  dxSkinXmas2008Blue, cxCheckBox, cxDBEdit;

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
    grpOpcao: TGroupBox;
    cbbOpcao: TJvComboBox;
    tsConfigComissao: TTabSheet;
    pnlConfiguracao: TPanel;
    grp1: TGroupBox;
    chckCVC_PEDIDO_VENDA: TcxDBCheckBox;
    chckCVC_PRE_VENDA: TcxDBCheckBox;
    chckCVC_CUPOM_FISCAL: TcxDBCheckBox;
    chckCVC_NFC_E: TcxDBCheckBox;
    btnConfig: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtDtIniEmissaolExit(Sender: TObject);
    procedure btnGraficoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cbbOpcaoChange(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnConfigClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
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
  vTipo, vTitulo, vVendedor, vLocalComissao: string;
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

procedure TfrmRelComissaoPorRecebimento.btnConfigClick(Sender: TObject);
begin
  inherited;
  UClassVendedor.FinalizarCadastroConf('CON');
  pgcManutencao.ActivePage := tsFiltros;
  pgcManutencaoChange(Self);
  UClassVendedor.AbrirQueryConf;
end;

procedure TfrmRelComissaoPorRecebimento.btnConfirmarClick(Sender: TObject);
//var
//  vAbertura: TParametro;
begin
  inherited;
  try
    try
      PreencherFiltros;
      UClassVendedor.FecharQueryRelComissaoVendedorPorRecebimento;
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
      if (cbbOpcao.ItemIndex = 0) then
      begin
        UClassVendedor.AbrirQueryRelComissaoVendedorPorRecebimento(cbbOrdem.ItemIndex,
                                                                   vTipo,
                                                                   vVendedor,
                                                                   vDtIniEmissao,
                                                                   vDtFimEmissao,
                                                                   vDataInicial,
                                                                   vDataFinal,
                                                                   vLocalComissao);
      end
      else
      begin
        UClassVendedor.AbrirQueryRelComissaoSupervisorPorRecebimento(cbbOrdem.ItemIndex,
                                                                     vTipo,
                                                                     vVendedor,
                                                                     vDtIniEmissao,
                                                                     vDtFimEmissao,
                                                                     vDataInicial,
                                                                     vDataFinal,
                                                                     vLocalComissao);
      end;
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

procedure TfrmRelComissaoPorRecebimento.cbbOpcaoChange(Sender: TObject);
begin
  inherited;
  if (cbbOpcao.ItemIndex = 0) then
    grpVendedor.Caption := '| Vendedor |'
  else
    grpVendedor.Caption := '| Supervisor |'
end;

procedure TfrmRelComissaoPorRecebimento.edtCodigoVendedorButtonClick(
  Sender: TObject);
var
  pFiltraSupervisor : string;
begin
  inherited;
  if cbbOpcao.ItemIndex = 1 then
    pFiltraSupervisor := 'S';
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(pFiltraSupervisor), 835, 600);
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

procedure TfrmRelComissaoPorRecebimento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  DMVendedor.fdqryCOMISSAO_VEND_CONFIG.Close;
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
  cbbOpcao.SetFocus;
  tsConfRDPrint.TabVisible := False;
  pgcManutencaoChange(Self);
  UClassVendedor.AbrirQueryConf;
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
  DMVendedor.frxComissaoRec.ShowReport();
end;

procedure TfrmRelComissaoPorRecebimento.pgcManutencaoChange(Sender: TObject);
begin
  inherited;

  if (pgcManutencao.TabIndex = 0) then
  begin
    btnConfig.Visible := False;
    btnConfirmar.Visible := True;
    btnCancelar.Visible := True;
    btnGrafico.Visible := True;
  end
  else
  if (pgcManutencao.TabIndex = 1) then
  begin
    UClassVendedor.IniciarCadastroConf();
    btnConfig.Visible := True;
    btnGrafico.Visible := False;
    btnConfirmar.Visible := False;
    btnCancelar.Visible := False;
  end;
end;

procedure TfrmRelComissaoPorRecebimento.PreencherFiltros;
begin
  vVendedor      := EmptyStr;
  vTipo          := EmptyStr;
  vTitulo        := EmptyStr;
  vLocalComissao := EmptyStr;
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDtIniEmissao  := edtDtIniEmissaol.Date;
  vDtFimEmissao  := edtDtFimEmissao.Date;

  vDataInicial   := edtDataInicial.Date;
  vDataFinal     := edtDataFinal.Date;

  case (cbbTipo.ItemIndex) of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

  if ((edtDtIniEmissaol.Date > 0) and (edtDtFimEmissao.Date > 0))  then
    vTitulo := ('Emissão: ' + edtDtIniEmissaol.Text + ' até ' + edtDtFimEmissao.Text) + ' \ ';

  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date > 0))  then
    vTitulo := vTitulo + ('Recebimento: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := edtCodigoVendedor.Text;
    if (cbbOpcao.ItemIndex = 0) then
      vTitulo := vTitulo + ' \ Vendedor: ' + edtNomeVendedor.Text
    else
      vTitulo := vTitulo + ' \ Supervisor: ' + edtNomeVendedor.Text;
  end;

  if (DMVendedor.fdqryCOMISSAO_VEND_CONFIGCVC_PEDIDO_VENDA.AsString = 'S') then
  begin
    vLocalComissao := ' and ((tb_recebimento.rec_origem = ''VENDA'') ';
  end;

  if (DMVendedor.fdqryCOMISSAO_VEND_CONFIGCVC_PRE_VENDA.AsString = 'S') then
  begin
    if (vLocalComissao = EmptyStr) then
     vLocalComissao := vLocalComissao + ' And ('
    else
     vLocalComissao := vLocalComissao + ' or ';

    vLocalComissao := vLocalComissao + ' (tb_recebimento.rec_origem = ''ORCAMENTO'') ';
  end;

  if (DMVendedor.fdqryCOMISSAO_VEND_CONFIGCVC_CUPOM_FISCAL.AsString = 'S') then
  begin
    if (vLocalComissao = EmptyStr) then
     vLocalComissao := vLocalComissao + ' And ('
    else
     vLocalComissao := vLocalComissao + ' or ';

    vLocalComissao := vLocalComissao + ' (tb_recebimento.rec_origem = ''ORCAMENTO'') ';
  end;

  if (DMVendedor.fdqryCOMISSAO_VEND_CONFIGCVC_NFC_E.AsString = 'S') then
  begin
    if (vLocalComissao = EmptyStr) then
     vLocalComissao := vLocalComissao + ' And ('
    else
     vLocalComissao := vLocalComissao + ' or ';

    vLocalComissao := vLocalComissao + ' (tb_recebimento.rec_origem = ''NF.EMIT'') ';
  end;

  if not(vLocalComissao = EmptyStr) then
    vLocalComissao := vLocalComissao + ')';
end;

end.
