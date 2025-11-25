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
  dxSkinXmas2008Blue, cxCheckBox, cxDBEdit, System.IniFiles, Vcl.ExtDlgs;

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
    chckCVC_MANUAL: TcxDBCheckBox;
    btnImprimir80mm: TBitBtn;
    TabSheet1: TTabSheet;
    grpImpressao: TGroupBox;
    lbl6: TLabel;
    btnArquivo: TBitBtn;
    Label1: TLabel;
    btnSintetico: TBitBtn;
    Label2: TLabel;
    btnAnalitico: TBitBtn;
    dlgOpenPicPicture: TOpenPictureDialog;
    edtREL_ARQUIVO_SINTETICO: TEdit;
    edtREL_ARQUIVO_ANALITICO: TEdit;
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
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnImprimir80mmClick(Sender: TObject);
    procedure btnSinteticoClick(Sender: TObject);
    procedure btnAnaliticoClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosVendedor();
    procedure CarregarDadosTecnico();
    procedure PreencherFiltros;
    procedure GerarRelatorio(pTipo: string = 'NORMAL');

    procedure GravarConfiguracao(Filtro: Integer);
    procedure LerConfiguracao();

  public
    { Public declarations }
  end;

var
  frmRelComissaoPorRecebimento: TfrmRelComissaoPorRecebimento;
  vTipo, vTitulo, vVendedor, vLocalComissao, vFiltro: string;
  vDataInicial, vDataFinal, vDtIniEmissao, vDtFimEmissao: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UClassVendedor, UDMVendedor, UManGrafico,
  UDMGrafico, UClassGrafico, UDMTecnico, UClassTecnico;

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

procedure TfrmRelComissaoPorRecebimento.btnImprimir80mmClick(Sender: TObject);
begin
  inherited;
  UClassVendedor.FinalizarCadastroConf('CON');
  UClassVendedor.AbrirQueryConf;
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

      UClassVendedor.AbrirQueryRelComissaoVendedorPorRecebimento(cbbOrdem.ItemIndex,
                                                                 vTipo,
                                                                 vVendedor,
                                                                 vDtIniEmissao,
                                                                 vDtFimEmissao,
                                                                 vDataInicial,
                                                                 vDataFinal,
                                                                 vLocalComissao);

      if (DMVendedor.fdmComissaoRec.RecordCount > 0) then
      begin
        if (vTipo = 'S') then
        begin
          GerarRelatorio('80mmSintetico');
        end;
        if (vTipo = 'A') then
        begin
          GerarRelatorio('80mmAnalitico');
        end;
      end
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

procedure TfrmRelComissaoPorRecebimento.btnSinteticoClick(Sender: TObject);
begin
  inherited;
  begin
    if dlgOpenPicPicture.Execute then
      edtREL_ARQUIVO_SINTETICO.Text := dlgOpenPicPicture.FileName;
    GravarConfiguracao(1);
  end;
end;

procedure TfrmRelComissaoPorRecebimento.btnAnaliticoClick(Sender: TObject);
begin
  inherited;
    if dlgOpenPicPicture.Execute then
      edtREL_ARQUIVO_ANALITICO.Text := dlgOpenPicPicture.FileName;
   GravarConfiguracao(2);
end;

procedure TfrmRelComissaoPorRecebimento.btnConfirmarClick(Sender: TObject);
//var
//  vAbertura: TParametro;
begin
  inherited;
  UClassVendedor.FinalizarCadastroConf('CON');
  UClassVendedor.AbrirQueryConf;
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
      if (cbbOpcao.ItemIndex = 1) then
      begin
        UClassVendedor.AbrirQueryRelComissaoSupervisorPorRecebimento(cbbOrdem.ItemIndex,
                                                                     vTipo,
                                                                     vVendedor,
                                                                     vDtIniEmissao,
                                                                     vDtFimEmissao,
                                                                     vDataInicial,
                                                                     vDataFinal,
                                                                     vLocalComissao);
      end
      else
      if (cbbOpcao.ItemIndex = 2) then
      begin
        UClassVendedor.AbrirQueryRelComissaoTecnicoPorRecebimento(cbbOrdem.ItemIndex,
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

procedure TfrmRelComissaoPorRecebimento.CarregarDadosTecnico;
var
  vTecnico: TTecnico;
begin
  if (edtCodigoVendedor.Text = EmptyStr) then
    Exit;
  vTecnico := UClassTecnico.RetornarDadosTecnico(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vTecnico.TecId);
    edtNomeVendedor.Text := vTecnico.TeclNome;
  finally
    FreeAndNil(vTecnico);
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
  begin
    grpVendedor.Caption := '| Vendedor |';
    btnGrafico.Visible := True;
  end
  else
  if (cbbOpcao.ItemIndex = 1) then
  begin
    grpVendedor.Caption := '| Supervisor |';
    btnGrafico.Visible := False;
  end
  else
  if (cbbOpcao.ItemIndex = 2) then
  begin
    grpVendedor.Caption := '| Técnico |';
    btnGrafico.Visible := False;
  end;

  cbbOrdem.Items.Clear;
  if (cbbOpcao.ItemIndex = 0) then
  begin
    cbbOrdem.Items.Add('VENDEDOR');
    cbbOrdem.Items.Add('VLR COMISSÃO');
    cbbOrdem.Items.Add('VLR DEVOLVIDO');
    cbbOrdem.Items.Add('VLR JUROS');
    cbbOrdem.Items.Add('VLR MULTA');
    cbbOrdem.Items.Add('VLR TOTAL');
  end
  else
  if (cbbOpcao.ItemIndex = 1) then
  begin
    cbbOrdem.Items.Add('SUPERVISOR');
    cbbOrdem.Items.Add('VLR COMISSÃO');
    cbbOrdem.Items.Add('VLR DEVOLVIDO');
    cbbOrdem.Items.Add('VLR JUROS');
    cbbOrdem.Items.Add('VLR MULTA');
    cbbOrdem.Items.Add('VLR TOTAL');
  end
  else
  if (cbbOpcao.ItemIndex = 2) then
  begin
    cbbOrdem.Items.Add('TECNICO');
    cbbOrdem.Items.Add('VLR COMISSÃO');
    cbbOrdem.Items.Add('VLR DEVOLVIDO');
    cbbOrdem.Items.Add('VLR JUROS');
    cbbOrdem.Items.Add('VLR MULTA');
    cbbOrdem.Items.Add('VLR TOTAL');
  end;
  cbbOrdem.ItemIndex := 0;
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
    if (cbbOpcao.ItemIndex < 2) then
    begin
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
    end
    else
    begin
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassTecnico.RetornaQueryPesquisa(), 780, 500);
      try
        FrmPesquisar.Caption := FrmPesquisar.Caption + 'Técnico';
        if frmPesquisar.ShowModal = mrOk then
        begin
          edtCodigoVendedor.Text := DMTecnico.fdqryPESQUISA_TECNICOTEC_ID.AsString;
          CarregarDadosTecnico;
        end;
      finally
        FrmPesquisar.Release;
        UClassTecnico.FecharQueryPesquisa;
      end;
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
    if (cbbOpcao.ItemIndex < 2) then
      CarregarDadosVendedor
    else
      CarregarDadosTecnico;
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
var
  Ini: TIniFile;
  CaminhoIni: String;
begin
  inherited;
  cbbOpcao.SetFocus;
  tsConfRDPrint.TabVisible := False;
  pgcManutencaoChange(Self);
  UClassVendedor.AbrirQueryConf;
  cbbOpcaoChange(Self);
  CaminhoIni := (ExtractFilePath(Application.ExeName) + '\Grids\RelComissaoPorRecebimento.ini');
  Ini := TIniFile.Create(CaminhoIni);
  try
    edtREL_ARQUIVO_SINTETICO.Text := Ini.ReadString('CONFIGURACAO', 'REL VENDEDOR SINTETICO', edtREL_ARQUIVO_SINTETICO.Text);
    edtREL_ARQUIVO_ANALITICO.Text := Ini.ReadString('CONFIGURACAO', 'REL VENDEDOR ANALITICO', edtREL_ARQUIVO_ANALITICO.Text);
  finally
    Ini.Free;
  end;
end;

procedure TfrmRelComissaoPorRecebimento.GerarRelatorio(pTipo: string = 'NORMAL');
var
  ArquivoINI: TIniFile;
  CaminhoIni: string;
  CaminhoRelatorio: string;
begin
  CaminhoIni := (ExtractFilePath(Application.ExeName) + '\Grids\RelComissaoPorRecebimento.ini');
  ArquivoINI := TIniFile.Create(CaminhoIni);
  if (pTipo = 'NORMAL') then
  begin
    DMVendedor.fdmComissaoRec.Refresh;
    DMVendedor.frxComissaoRec.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMVendedor.frxComissaoRec.variables['vDescFiltros'] := QuotedStr(vTitulo);
    DMVendedor.frxComissaoRec.variables['vTipo']        := QuotedStr(vTipo);

    if (cbbOpcao.ItemIndex = 0) then
      DMVendedor.frxComissaoRec.variables['vTipoVendedor']  := QuotedStr('V')
    else
    if (cbbOpcao.ItemIndex = 1) then
      DMVendedor.frxComissaoRec.variables['vTipoVendedor']  := QuotedStr('S')
    else
    if (cbbOpcao.ItemIndex = 2) then
      DMVendedor.frxComissaoRec.variables['vTipoVendedor']  := QuotedStr('T');

    DMVendedor.frxComissaoRec.ShowReport();
  end
  else
  if (pTipo ='80mmSintetico') then
  begin
    try
      CaminhoRelatorio := ArquivoINI.ReadString('CONFIGURACAO', 'REL VENDEDOR SINTETICO', edtREL_ARQUIVO_SINTETICO.Text);
    finally
      ArquivoINI.Free;
    end;
    // Valida o caminho e carrega o arquivo
    if (Trim(CaminhoRelatorio) <> '') and (FileExists(CaminhoRelatorio)) then
    begin
      try
        DMVendedor.frxrprtTICKET_COMISSAO_VENDEDOR.Clear;
        DMVendedor.frxrprtTICKET_COMISSAO_VENDEDOR.LoadFromFile(CaminhoRelatorio);
      except
        on E: Exception do
        begin
          ShowMessage('Falha ao carregar FR3 80mm Sintético: ' + E.Message);
          Exit;
        end;
      end;
    end
    else if (Trim(CaminhoRelatorio) <> '') then
    begin
      ShowMessage('Aviso: Arquivo (80mm Sintético) configurado não foi encontrado.');
    end;

    DMVendedor.frxrprtTICKET_COMISSAO_VENDEDOR.variables['vFiltro'] := QuotedStr(vFiltro);
    DMVendedor.frxrprtTICKET_COMISSAO_VENDEDOR.ShowReport();
  end
  else
  if (pTipo ='80mmAnalitico') then
  begin
    try
      CaminhoRelatorio := ArquivoINI.ReadString('CONFIGURACAO', 'REL VENDEDOR ANALITICO', edtREL_ARQUIVO_ANALITICO.Text);
    finally
      ArquivoINI.Free;
    end;
    // Valida o caminho e carrega o arquivo
    if (Trim(CaminhoRelatorio) <> '') and (FileExists(CaminhoRelatorio)) then
    begin
      try
        DMVendedor.frxrprtTICKET_COMISSAO_VENDEDOR_ANALITICO.Clear;
        DMVendedor.frxrprtTICKET_COMISSAO_VENDEDOR_ANALITICO.LoadFromFile(CaminhoRelatorio);
      except
        on E: Exception do
        begin
          ShowMessage('Falha ao carregar FR3 80mm Analítico: ' + E.Message);
          Exit;
        end;
      end;
    end
    else if (Trim(CaminhoRelatorio) <> '') then
    begin
      ShowMessage('Aviso: Arquivo (80mm Analítico) configurado não foi encontrado.');
    end;

    DMVendedor.fdmComissaoRec.Refresh;
    DMVendedor.frxComissaoRec.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMVendedor.frxComissaoRec.variables['vDescFiltros'] := QuotedStr(vTitulo);
    DMVendedor.frxComissaoRec.variables['vTipo']        := QuotedStr(vTipo);

    if (cbbOpcao.ItemIndex = 0) then
      DMVendedor.frxComissaoRec.variables['vTipoVendedor']  := QuotedStr('V')
    else
    if (cbbOpcao.ItemIndex = 1) then
      DMVendedor.frxComissaoRec.variables['vTipoVendedor']  := QuotedStr('S')
    else
    if (cbbOpcao.ItemIndex = 2) then
      DMVendedor.frxComissaoRec.variables['vTipoVendedor']  := QuotedStr('T');

    DMVendedor.frxrprtTICKET_COMISSAO_VENDEDOR_ANALITICO.variables['vFiltro'] := QuotedStr(vFiltro);
    DMVendedor.frxrprtTICKET_COMISSAO_VENDEDOR_ANALITICO.ShowReport();
  end;
end;

procedure TfrmRelComissaoPorRecebimento.GravarConfiguracao(Filtro: Integer);
Var ArqINI : String ;
    INI : TIniFile ;
begin
  inherited;

  ArqINI := (ExtractFilePath(Application.ExeName) + '\Grids\RelComissaoPorRecebimento.ini');

  INI := TIniFile.Create(ArqINI);
  try
    case Filtro of
     1:
     begin
       Ini.WriteString('CONFIGURACAO', 'REL VENDEDOR SINTETICO', edtREL_ARQUIVO_SINTETICO.Text);
     end;

     2:
     begin
       Ini.WriteString('CONFIGURACAO', 'REL VENDEDOR ANALITICO', edtREL_ARQUIVO_ANALITICO.Text);
     end;

    end;
//    Ini.WriteBool('CONFIGURACAO', 'PEDIDO VENDA', chckCVC_PEDIDO_VENDA.Checked);
//    Ini.WriteBool('CONFIGURACAO', 'PRE VENDA', chckCVC_PRE_VENDA.Checked);
//    Ini.WriteBool('CONFIGURACAO', 'CUPOM FISCAL', chckCVC_CUPOM_FISCAL.Checked);
//    Ini.WriteBool('CONFIGURACAO', 'NFC-E/NF-E', chckCVC_NFC_E.Checked);
  finally
    INI.Free ;
  end;
//  Self.Close;
end;

procedure TfrmRelComissaoPorRecebimento.LerConfiguracao;
var
  ArqINI : TIniFile;
begin
  inherited;
  ArqINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + '\Grids\RelComissaoPorRecebimento.ini');
  try
    chckCVC_PEDIDO_VENDA.Checked := ArqINI.ReadBool('CONFIGURACAO', 'PEDIDO VENDA', False);
    chckCVC_PRE_VENDA.Checked := ArqINI.ReadBool('CONFIGURACAO', 'PRE VENDA', False);
    chckCVC_CUPOM_FISCAL.Checked := ArqINI.ReadBool('CONFIGURACAO', 'CUPOM FISCAL', False);
    chckCVC_NFC_E.Checked := ArqINI.ReadBool('CONFIGURACAO', 'NFC-E/NF-E', False);
  finally
    ArqINI.Free;
  end;
end;

procedure TfrmRelComissaoPorRecebimento.pgcManutencaoChange(Sender: TObject);
begin
  inherited;

  if (pgcManutencao.TabIndex = 0) then
  begin
    btnConfirmar.Visible := True;
    btnCancelar.Visible := True;
    btnGrafico.Visible := True;
    btnImprimir80mm.Visible := True;
  end
  else
  if (pgcManutencao.TabIndex = 1) then
  begin
    UClassVendedor.IniciarCadastroConf();
    btnGrafico.Visible := False;
    btnConfirmar.Visible := False;
    btnCancelar.Visible := False;
    btnImprimir80mm.Visible := False;
  end
  else
  if (pgcManutencao.TabIndex = 3) then
  begin
    UClassVendedor.IniciarCadastroConf();
    btnGrafico.Visible := False;
    btnConfirmar.Visible := False;
    btnCancelar.Visible := False;
    btnImprimir80mm.Visible := False;
  end;
end;

procedure TfrmRelComissaoPorRecebimento.PreencherFiltros;
begin
  vVendedor      := EmptyStr;
  vTipo          := EmptyStr;
  vTitulo        := EmptyStr;
  vFiltro        := EmptyStr;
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
  begin
    vFiltro := ('Emissão: ' + edtDtIniEmissaol.Text + ' até ' + edtDtFimEmissao.Text);
    vTitulo := ('Emissão: ' + edtDtIniEmissaol.Text + ' até ' + edtDtFimEmissao.Text) + ' \ ';
  end;

  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date > 0))  then
  begin
    vFiltro := vFiltro + ('Recebimento: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
    vTitulo := vTitulo + ('Recebimento: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
  end;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := edtCodigoVendedor.Text;
    if (cbbOpcao.ItemIndex = 0) then
      vTitulo := vTitulo + ' \ Vendedor: ' + edtNomeVendedor.Text
    else
    if (cbbOpcao.ItemIndex = 1) then
      vTitulo := vTitulo + ' \ Supervisor: ' + edtNomeVendedor.Text
    else
    if (cbbOpcao.ItemIndex = 2) then
      vTitulo := vTitulo + ' \ Técnico: ' + edtNomeVendedor.Text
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

  if (DMVendedor.fdqryCOMISSAO_VEND_CONFIGCVC_MANUAL.AsString = 'S') then
  begin
    if (vLocalComissao = EmptyStr) then
     vLocalComissao := vLocalComissao + ' And ('
    else
     vLocalComissao := vLocalComissao + ' or ';

    vLocalComissao := vLocalComissao + ' (tb_recebimento.rec_origem = ''MANUAL'') ';
  end;

  if not(vLocalComissao = EmptyStr) then
    vLocalComissao := vLocalComissao + ')';
end;

end.
