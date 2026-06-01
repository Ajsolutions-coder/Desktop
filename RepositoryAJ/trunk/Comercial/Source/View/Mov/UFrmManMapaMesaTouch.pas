unit UFrmManMapaMesaTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.DBCGrids, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalc, Vcl.Mask, JvExMask,
  JvToolEdit, JvBaseEdits, JvExControls, JvLabel, System.DateUtils, Vcl.Menus,
  cxButtons, System.ImageList, Vcl.ImgList, cxNavigator, cxDBNavigator,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, Data.DB,
  cxDBData, cxCheckBox, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, System.IniFiles,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, cxImageList, dxSkinWXI, dxUIAClasses,
  dxBarBuiltInMenu, cxPC;

type
  TfrmManMapaMesaTouch = class(TFrmManPadrao)
    btnNovo: TBitBtn;
    dbctrlgrdMesa: TDBCtrlGrid;
    tmrDataHora: TTimer;
    statPrincipal: TStatusBar;
    edtNumero: TJvCalcEdit;
    btnOpcoes: TcxButton;
    pmOpcoes: TPopupMenu;
    FechamentodeCaixa1: TMenuItem;
    CTRLRSangria1: TMenuItem;
    CTRLSSuprimento1: TMenuItem;
    ilOpcoes: TcxImageList;
    btnBalcao: TBitBtn;
    imgMesa: TImage;
    lblFundo: TLabel;
    lblInformacao2: TLabel;
    lblInformacao1: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    btnTrocar: TBitBtn;
    N1: TMenuItem;
    F5Atualizar1: TMenuItem;
    F1Configurao1: TMenuItem;
    Imagens: TImageList;
    dbnvgListaProduto: TcxDBNavigator;
    F8Imprimir1: TMenuItem;
    F10Grafico1: TMenuItem;
    btnImprimir: TBitBtn;
    btnGrafico: TBitBtn;
    F11CancelaVenda1: TMenuItem;
    tsNFCe: TTabSheet;
    pnl1: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1ORC_SELECIONAR_NFCE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_TIPO_MOVIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    gridItensDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DESCONTO_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_ACRESCIMO_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_PERC_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_COMANDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_STATUS_DELIVERY: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_TIPO_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_FORMA_DESC_EMISSAO: TcxGridDBColumn;
    gridItensDBTableView1NFE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    gridItensDBTableView1CadastroDBTableView2ORCP_PARCELA: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView2ORCP_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView2ORCP_VALOR: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnNFCe: TBitBtn;
    btnAlterar: TBitBtn;
    pnlNFCe: TPanel;
    mniN2: TMenuItem;
    mniConfigurarTela1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure dbctrlgrdMesaPaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbctrlgrdMesaClick(Sender: TObject);
    procedure lblMesaInformacaoClick(Sender: TObject);
    procedure imgMesaClick(Sender: TObject);
    procedure tmrDataHoraTimer(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtNumeroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FechamentodeCaixa1Click(Sender: TObject);
    procedure CTRLRSangria1Click(Sender: TObject);
    procedure CTRLSSuprimento1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnBalcaoClick(Sender: TObject);
    procedure btnTrocarClick(Sender: TObject);
    procedure F5Atualizar1Click(Sender: TObject);
    procedure F1Configurao1Click(Sender: TObject);
    procedure btnComidaKiloClick(Sender: TObject);
    procedure F10Grafico1Click(Sender: TObject);
    procedure F8Imprimir1Click(Sender: TObject);
    procedure btnGraficoClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure F11CancelaVenda1Click(Sender: TObject);
    procedure btnNFCeClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure mniConfigurarTela1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao;
    procedure AtualizarMesas();
    procedure FinalizarMesas();
    procedure ZerarTempo();
    procedure EmitirSuprimentoSangria(pTipo: string);
    procedure TransferenciaMesas;

    procedure AbrirFormularioNota();
    procedure TransmitirNFCe(pIdOrcamento, pNFCe: Integer; pLote: string; pAcaoNota: string = 'I');
    procedure EnviarLoteNFCe();
    procedure AbrirFormularioManutencaoNFCe();

    procedure MostrarMensagem();

    procedure ConfigurarTelaTouch();
  public
    { Public declarations }
    var
      vAbrirVenda, vStatuServicoNFCe: Boolean;
      vIdOrigemNFCe, vIdNFCe, vSerieNFCe, vCodNFCe: Integer;
  end;

var
  frmManMapaMesaTouch: TfrmManMapaMesaTouch;
  vAcaoTouch: string;
  vVenda, vMesa, vComanda, vVendedor, vPessoas: Integer;
  vTimePreparacao: TDateTime;
  vConsumindo, vOciosa, vPerdida: integer;

implementation

uses
  UFrmManTecladoComandaTouch, UfrmManTecladoVendedorTouch, UDMOrcamento, UClassGlobal, UClassOrcamento, UFrmManBalcaoTouch,
  UMovOrcamento, UManOrcamento, UFrmManVendaOrcamento, UCadOrcamentoConfig, UDMOrcamentoConfig, UManFechamentoCaixa,
  UFrmOrcamentoSuprimentoSangria, UManTransferenciaMesa, URelGraficoVendasGeral, UManVendaOrcamentoTouch,
  UClassNotaFiscalEmitida, UDMNFCe, UManNotaFiscalEmitida, ULoadingNFe, UFrmManImportarPreVendaMapa, UFrmProdutoNaoCadastrado,
  UManConfiguraTelaTouch;

{$R *.dfm}

procedure TfrmManMapaMesaTouch.AbrirFormularioManutencao;
var
  vStatusPreVenda: string;
begin
  TGlobal.GetInstance.vTirarNFCe := False;

  try
    ParametroAbertura.pInteger01 := vVenda;
    FrmManOrcamento := TFrmManOrcamento.Create(Self, vAcaoTouch, ParametroAbertura);
    FrmManOrcamento.ShowModal;
  finally
    FrmManOrcamento.Release;
    AtualizarMesas;
  end;

  vStatusPreVenda := UClassOrcamento.RetornaStatusUltimaPreVenda(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);

  try
    if (vSerieNFCe > 0) then
    begin
      //S = Somente Venda
      //P = Escolher Produto
      //D = Emitir NFCe ao gravar
      if (vStatusPreVenda <> 'C') then
      begin
        if ((DMOrcamento.fdqryTB_ECFECF_PRE_VENDA.AsString = 'D') or (TGlobal.GetInstance.vTirarNFCe)) then //Se deu tudo certo emite o NFC-e
        begin
          //Mostrar msg
          Self.MostrarMensagem;
          Sleep(500);

          vIdOrigemNFCe := TGlobal.GetInstance.vIdOrigemNFCe;
          if (UClassOrcamento.VerificarSeOrcamentoTemPgto(vIdOrigemNFCe) > 0) then
          begin
            TransmitirNFCe(vIdOrigemNFCe, 0, 'N');

            //Atualiza o status da comanda
            UClassNotaFiscalEmitida.AlterarStatusPreVenda(vIdOrigemNFCe, 'I', DMOrcamento.fdtrnsOrcamento);
          end;

          if (UClassOrcamento.RetornaStatusUltimaNFCe(vIdNFCe) = 'T') then
          begin
            if (UClassOrcamento.VerificarSeOrcamentoTemPgto(vIdOrigemNFCe, 'PZ') > 0) then
            begin
              if (MessageDlg('Deseja Imprimir Notinhas do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
                UClassOrcamento.GerarReimpressãoPromissoria(vIdOrigemNFCe);
            end;
          end;
        end;
      end;
    end;
  finally
    pnlNFCe.Visible := False;
  end;
end;

procedure TfrmManMapaMesaTouch.AbrirFormularioManutencaoNFCe;
begin
  if (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsString = EmptyStr) then
    Exit;

  if (vAcaoManutencao <> 'V') then
  begin
    if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'T') then
      raise Exception.Create('Não é possível Alterar NFC-e com Status TRANSMITIDA.');

    if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'E') then
      raise Exception.Create('Não é possível Alterar NFC-e com Status ENVIADA POR EMAIL.');

    if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar NFC-e com Status CANCELADA.');
  end;

  try
    ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_NOTA_FISCAL.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmManMapaMesaTouch.AbrirFormularioNota;
begin
  if (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  try
    ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_NOTA_FISCAL.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, 'NFE', ParametroAbertura);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmManMapaMesaTouch.AtualizarMesas;
begin
  UClassOrcamento.AbrirQueryListaOrcamentoTouch();
  DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCH.Refresh;
  dbctrlgrdMesa.Refresh;
  ZerarTempo;
end;

procedure TfrmManMapaMesaTouch.btnNFCeClick(Sender: TObject);
var
  vStatusOrc: string;
  vNumeroOrcamento, vNumeroComanda: Integer;
begin
  tmrDataHora.Enabled := False;
  try
    if (pgcManutencao.ActivePage.Name = 'tsNFCe') then
    begin
      if (UClassOrcamento.VerificarSeOrcamentoTemPgto(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger) > 0) then
      begin
        if (DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsInteger > 0) then
        begin
          if (UClassOrcamento.VerificarSeTemItemNaNFCe(DMOrcamento.fdqryLISTA_ORCAMENTONF_ID.AsInteger,
                                                       DMOrcamento.fdqryLISTA_ORCAMENTONF_SERIE.AsInteger) > 0)
          then
            AbrirFormularioNota
          else
          begin
            TransmitirNFCe(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger,
                           DMOrcamento.fdqryLISTA_ORCAMENTONF_ID.AsInteger,
                           'N',
                           'A');
          end;
        end
        else
        begin
          TransmitirNFCe(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger, 0, 'N');
        end;
      end;
      DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
    end
    else
    begin
      try
        //Abre tela para digitar o número do orcamento
        frmManImportarPreVendaMapa := TfrmManImportarPreVendaMapa.Create(Self, '', ParametroAbertura);
        if (frmManImportarPreVendaMapa.ShowModal = mrOk) then
        begin
          if (DMOrcamento.fdqryPESQUISA_ORCAMENTO.RecordCount > 0) then
          begin
            //Pego número do orçamento
            vNumeroOrcamento := frmManImportarPreVendaMapa.vIDOrcamento;
            vNumeroComanda := frmManImportarPreVendaMapa.vIDComanda;
            vStatusOrc := DMOrcamento.fdqryPESQUISA_ORCAMENTOORC_STATUS.AsString;

            //Salvo o status para poder cancelar
            vStatusAnt := DMOrcamento.fdqryPESQUISA_ORCAMENTONF_STATUS.AsString;

            if (DMOrcamento.fdqryPESQUISA_ORCAMENTONF_STATUS.AsString = 'C') then
              raise Exception.Create('NFC-e Cancelada.');

            try
              ParametroAbertura.pInteger01 := DMOrcamento.fdqryPESQUISA_ORCAMENTOORC_ID.AsInteger;
              FrmManOrcamento := TFrmManOrcamento.Create(Self, 'A', ParametroAbertura);
              FrmManOrcamento.ShowModal;
            finally
              FrmManOrcamento.Release;
            end;

            if (UClassOrcamento.VerificarSeOrcamentoTemPgto(DMOrcamento.fdqryPESQUISA_ORCAMENTOORC_ID.AsInteger) > 0) then
            begin
              if (DMOrcamento.fdqryPESQUISA_ORCAMENTONF_NUMERO.AsInteger > 0) then
              begin
                if (UClassOrcamento.VerificarSeTemItemNaNFCe(DMOrcamento.fdqryPESQUISA_ORCAMENTONF_ID.AsInteger,
                                                             DMOrcamento.fdqryPESQUISA_ORCAMENTONF_SERIE.AsInteger) > 0)
                then
                  AbrirFormularioNota
                else
                begin
                  TransmitirNFCe(DMOrcamento.fdqryPESQUISA_ORCAMENTOORC_ID.AsInteger,
                                 DMOrcamento.fdqryPESQUISA_ORCAMENTONF_ID.AsInteger,
                                 'N',
                                 'A');
                end;
              end
              else
              begin
                TransmitirNFCe(DMOrcamento.fdqryPESQUISA_ORCAMENTOORC_ID.AsInteger, 0, 'N');
              end;

              //Atualiza o status da comanda
              UClassNotaFiscalEmitida.AlterarStatusPreVenda(DMOrcamento.fdqryPESQUISA_ORCAMENTOORC_ID.AsInteger,
                                                            'I',
                                                            DMOrcamento.fdtrnsOrcamento);
            end;

            DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
          end;
        end;
      finally
        UClassOrcamento.FecharQueryPesquisaOrcamento();
        FreeAndNil(frmManImportarPreVendaMapa);
      end;
    end;
  except
    UClassOrcamento.MostrarMensagem('Erro ao importar a venda.');
  end;

  AtualizarMesas;
  tmrDataHora.Enabled := True;
end;

procedure TfrmManMapaMesaTouch.btnAlterarClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'A';
  AbrirFormularioManutencaoNFCe;
end;

procedure TfrmManMapaMesaTouch.btnBalcaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManTecladoComandaTouch, frmManTecladoComandaTouch);
  try
    tmrDataHora.Enabled := False;
    frmManTecladoComandaTouch.ShowModal;
  finally
    tmrDataHora.Enabled := True;
    FreeAndNil(frmManTecladoComandaTouch);
    AtualizarMesas;
    edtNumero.SetFocus;
  end;
end;

procedure TfrmManMapaMesaTouch.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManMapaMesaTouch.btnComidaKiloClick(Sender: TObject);
begin
  inherited;
//  Application.CreateForm(TfrmManTecladoComandaTouch, frmManTecladoComandaTouch);
//  try
//    tmrDataHora.Enabled := False;
//    frmManTecladoComandaTouch.pTipoVenda := 'COMIDA KILO';
//    frmManTecladoComandaTouch.ShowModal;
//  finally
//    tmrDataHora.Enabled := True;
//    frmManTecladoComandaTouch.pTipoVenda := '';
//    FreeAndNil(frmManTecladoComandaTouch);
//    AtualizarMesas;
//    edtNumero.SetFocus;
//  end;
end;

procedure TfrmManMapaMesaTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  FinalizarMesas;
  AtualizarMesas;
  edtNumero.SetFocus;
end;

procedure TfrmManMapaMesaTouch.btnGraficoClick(Sender: TObject);
begin
  inherited;
  F10Grafico1Click(Self);
end;

procedure TfrmManMapaMesaTouch.btnImprimirClick(Sender: TObject);
begin
  inherited;
  F8Imprimir1Click(Self);
end;

procedure TfrmManMapaMesaTouch.btnNovoClick(Sender: TObject);
begin
  inherited;
  vAcaoTouch := 'I';
  AbrirFormularioManutencao;
  edtNumero.SetFocus;
end;

procedure TfrmManMapaMesaTouch.btnTrocarClick(Sender: TObject);
begin
  inherited;
  try
    TransferenciaMesas;
    AtualizarMesas;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.ConfigurarTelaTouch;
var
  ArqINI: string;
  ArquivoINI : TIniFile;
  vColuna, vLinha: String;
begin
  inherited;
  vColuna := EmptyStr;
  vLinha := EmptyStr;
  try
    if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
      ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraDEL.Ini'
    else
      ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

    ArquivoINI := TIniFile.Create(ArqINI);

    try
      vColuna := ArquivoINI.ReadString('TOUCH', 'COLUNA_MESA', vColuna);
      vLinha := ArquivoINI.ReadString('TOUCH', 'LINHA_MESA', vLinha);

      if not(Trim(vColuna) = EmptyStr) then
        dbctrlgrdMesa.ColCount := StrToIntDef(vColuna, 0);

      if not(Trim(vColuna) = EmptyStr) then
        dbctrlgrdMesa.RowCount := StrToIntDef(vLinha, 0);

      dbctrlgrdMesa.Refresh;
    finally
      ArquivoINI.Free;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ECF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.CTRLRSangria1Click(Sender: TObject);
begin
  inherited;
  if (UClassOrcamento.VerificarPermissao('Sangria')) then
    EmitirSuprimentoSangria('R');
end;

procedure TfrmManMapaMesaTouch.CTRLSSuprimento1Click(Sender: TObject);
begin
  inherited;
  if (UClassOrcamento.VerificarPermissao('Suprimento')) then
    EmitirSuprimentoSangria('S');
end;

procedure TfrmManMapaMesaTouch.dbctrlgrdMesaClick(Sender: TObject);
begin
  inherited;
  vAcaoTouch := 'A';
  vVenda := DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCHORC_ID.AsInteger;
  vMesa := DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCHORC_MESA.AsInteger;
  vComanda := DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCHORC_COMANDA.AsInteger;
  AbrirFormularioManutencao;
end;

procedure TfrmManMapaMesaTouch.dbctrlgrdMesaPaintPanel(DBCtrlGrid: TDBCtrlGrid;
  Index: Integer);
var
  vArqImagem, vStatusComanda, vMesa: String;
  vTempo: Integer;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCH.RecordCount > 0) then
  begin
    vTempo := (MinutesBetween(getNow, DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCHORC_DT_LANCAMENTO.AsDateTime));

    if (DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCHORC_TIPO_VENDA.AsString <> 'D') then
    begin
      if (vTempo >= vPerdida) then // perdida
        vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '\' + 'Comanda_Perdida.png';

      if ((vTempo >= vConsumindo) and (vTempo < vPerdida)) then // ociosa
        vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '\' + 'Comanda_Ociosa.png';

      if (vTempo < vConsumindo) then // Consumindo
        vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '\' + 'Comanda_Consumindo.png';
    end
    else
    begin
      if (vTempo >= vPerdida) then // perdida
        vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '\' + 'Delivery_Perdida.png';

      if ((vTempo >= vConsumindo) and (vTempo < vPerdida)) then // ociosa
        vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '\' + 'Delivery_Ociosa.png';

      if (vTempo < vConsumindo) then // Consumindo
        vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '\' + 'Delivery_Consumindo.png';
    end;

    if FileExists(vArqImagem) then
      imgMesa.Picture.LoadFromFile(vArqImagem);

    lblInformacao1.Top := lblFundo.Top;
    lblInformacao1.Left := lblFundo.Left;
    lblInformacao1.Width := lblFundo.Width;

    lblInformacao2.Left := lblFundo.Left;
    lblInformacao2.Top := (lblFundo.Top + (lblInformacao1.Height - 3));
    lblInformacao2.Height := (lblFundo.Height - (lblInformacao1.Height - 5));
    lblInformacao2.Width := lblFundo.Width;

    if (DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCHORC_MESA.AsInteger > 0) then
      vMesa := 'Mesa ' + FormatFloat('000', DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCHORC_MESA.AsInteger);

    lblInformacao1.Caption := FormatFloat('000', DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCHORC_COMANDA.AsInteger);
    lblInformacao2.Caption := 'R$ ' + FormatCurr('###0.00', DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCHORC_VALOR_TOTAL.AsCurrency) +
                              sLineBreak +
                              FormatDateTime('HH:MM', DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCHORC_DT_LANCAMENTO.AsDateTime) +
                              sLineBreak +
                              vMesa;
  end
  else
  begin
    imgMesa.Picture := nil;
    lblInformacao1.Caption := EmptyStr;
    lblInformacao2.Caption := EmptyStr;
    lblFundo.Color := clBtnFace;
  end;
end;

procedure TfrmManMapaMesaTouch.edtNumeroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    if (Trim(edtNumero.Text) = EmptyStr) then
      Exit;
    try
      vVenda := UClassOrcamento.VerificaSeExisteComanda(StrToInt(edtNumero.Text));

      if (vVenda > 0) then
      begin
        vAcaoTouch := 'A';
        AbrirFormularioManutencao;
        AtualizarMesas;
        edtNumero.Text := '0';
      end
      else
      begin
        MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
        edtNumero.SetFocus;
      end;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.EmitirSuprimentoSangria(pTipo: string);
var
  ParametroAberturaSupSan: TParametro;
begin
    //Abre tela para digitar o suprimento
  if (pTipo = 'S') then
    ParametroAberturaSupSan.pString01 := 'Suprimento'
  else
  if (pTipo = 'R') then
    ParametroAberturaSupSan.pString01 := 'Sangria';
  try
    FrmOrcamentoSuprimentoSangria := TFrmOrcamentoSuprimentoSangria.Create(Self, '', ParametroAberturaSupSan);
    if (FrmOrcamentoSuprimentoSangria.ShowModal = mrOk) then
    begin
      MessageDlg(ParametroAberturaSupSan.pString01 + ' emitido com sucesso.' , mtWarning, [mbOk], 0);
    end;
  finally
    FreeAndNil(FrmOrcamentoSuprimentoSangria);
    edtNumero.SetFocus;
  end;
end;

procedure TfrmManMapaMesaTouch.EnviarLoteNFCe;
var
  vStatusAnt: string;
  AberturaNF: TParametro;
  vMensagemErro: string;
  vRegistro, vQtdeSel: Integer;
  vDestinatario: string;
begin
  //Salvo o status para poder cancelar
  try
    vStatusAnt := DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString;
    vRegistro := 0;
    vQtdeSel := 0;

    vMensagemErro := EmptyStr;
    DMOrcamento.fdqryLISTA_ORCAMENTO.DisableControls;
    // Preencher NF-e
    try
      DMOrcamento.fdqryLISTA_ORCAMENTO.First;
      while not(DMOrcamento.fdqryLISTA_ORCAMENTO.Eof) do
      begin
        DMOrcamento.fdqryLISTA_ORCAMENTO.Edit;
          if ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE.AsString = 'S') and
             ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'D') or
              (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'V') or
              (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = EmptyStr)))
          then
          begin
            vQtdeSel := vQtdeSel + 1;

            if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'C') then
              raise Exception.Create('NFC-e Cancelada.');

            if not(UClassOrcamento.VerificarSeOrcamentoTemPgto(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger) > 0) then
              raise Exception.Create('Pré-Venda sem pagamento.');

            if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = EmptyStr) then
            begin
              TransmitirNFCe(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger,
                             DMOrcamento.fdqryLISTA_ORCAMENTONF_ID.AsInteger,
                             'LOTE');
            end
            else
            begin
              AberturaNF.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_NOTA_FISCAL.AsInteger;
              FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'NFE', AberturaNF);
              UClassNotaFiscalEmitida.IniciarCadastro('NFE', AberturaNF);
              FrmManNotaFiscalEmitida.btnGerarClick(nil);
            end;

            DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString := 'I';
          end;

          DMOrcamento.fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE.AsString := 'N';
        DMOrcamento.fdqryLISTA_ORCAMENTO.Post;

        DMOrcamento.fdqryLISTA_ORCAMENTO.Next;
      end;

      if (vQtdeSel = 0) then
        vMensagemErro := 'Nenhum registro foi selecionado - VERIFIQUE!';

      if (vMensagemErro <> EmptyStr) then
        MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

    finally
      if (vRegistro > 0) then
        DMOrcamento.fdqryLISTA_ORCAMENTO.Locate('ORC_ID', vRegistro);

      DMOrcamento.fdqryLISTA_ORCAMENTO.EnableControls;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.F10Grafico1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRelGraficoVendasGeral, frmRelGraficoVendasGeral);
  try
    frmRelGraficoVendasGeral.ShowModal;
  finally
    FreeAndNil(frmRelGraficoVendasGeral);
  end;
end;

procedure TfrmManMapaMesaTouch.F11CancelaVenda1Click(Sender: TObject);
begin
  inherited;
  if not(UClassOrcamento.VerificarPermissao('Cancelar Orçamento')) then
    exit;

  try
    Application.CreateForm(TfrmManVendaOrcamento, frmManVendaOrcamento);
    try
      if (frmManVendaOrcamento.ShowModal = mrOk) then
      begin
        vVenda := frmManVendaOrcamento.vIDOrcamento;
        UClassOrcamento.CancelarOrcamentoTouch(vVenda);
      end;
    finally
      FreeAndNil(frmManVendaOrcamento);
      DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCH.Refresh;
    end
  except
    raise Exception.Create('Erro ao importar a Mesa/Comanda.');
  end;
end;

procedure TfrmManMapaMesaTouch.F1Configurao1Click(Sender: TObject);
var
  vTipoConfig: string;
begin
  inherited;
  Application.CreateForm(TfrmCadOrcamentoConfig, frmCadOrcamentoConfig);
  try
    frmCadOrcamentoConfig.ShowModal;
  finally
    FreeAndNil(frmCadOrcamentoConfig);
  end;
  //Carrogo as configurações
  UClassOrcamento.CarregarConfiguracaoECF;
  UClassOrcamento.FecharQueryLista;
  UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);
  edtNumero.SetFocus;
  vConsumindo := DMOrcamento.fdqryTB_ECFECF_TEMPO_CONSUMINDO.AsInteger;
  vOciosa := (DMOrcamento.fdqryTB_ECFECF_TEMPO_PERDIDA.AsInteger - DMOrcamento.fdqryTB_ECFECF_TEMPO_CONSUMINDO.AsInteger);
  vPerdida := DMOrcamento.fdqryTB_ECFECF_TEMPO_PERDIDA.AsInteger;
end;

procedure TfrmManMapaMesaTouch.F5Atualizar1Click(Sender: TObject);
begin
  inherited;
  try
    AtualizarMesas;
    edtNumero.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.F8Imprimir1Click(Sender: TObject);
begin
  inherited;
  try
    if (DMOrcamento.fdqryTB_ECFECF_CONTROLA_MESA.AsString <> 'S') then
    begin
      Application.CreateForm(TfrmManVendaOrcamento, frmManVendaOrcamento);
      try
        if (frmManVendaOrcamento.ShowModal = mrOk) then
        begin
          vVenda := frmManVendaOrcamento.vIDOrcamento;
          UClassOrcamento.ImprimirTicketOrcamento(vVenda, True);
        end;
      finally
        FreeAndNil(frmManVendaOrcamento);
        edtNumero.SetFocus;
      end
    end
    else
    begin
      Application.CreateForm(TfrmManVendaOrcamentoTouch, frmManVendaOrcamentoTouch);
      try
        if (frmManVendaOrcamentoTouch.ShowModal = mrOk) then
        begin
          vVenda := frmManVendaOrcamentoTouch.vIDOrcamento;
          vPessoas := frmManVendaOrcamentoTouch.vQtdePessoas;
          UClassOrcamento.ImprimirTicketOrcamento(vVenda, True, vPessoas);
        end;
      finally
        FreeAndNil(frmManVendaOrcamentoTouch);
        edtNumero.SetFocus;
      end
    end;
  except
    raise Exception.Create('Erro ao importar a Mesa/Comanda.');
  end;
end;

procedure TfrmManMapaMesaTouch.FechamentodeCaixa1Click(Sender: TObject);
var
  vParametroFechamento: TParametro;
begin
  inherited;
  try
    vParametroFechamento.pInteger01 := 0;
    vParametroFechamento.pInteger02 := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
    vParametroFechamento.pString01 := 'N';
    FrmManFechamentoCaixa := TFrmManFechamentoCaixa.Create(Self, 'I', vParametroFechamento);
    FrmManFechamentoCaixa.ShowModal;
  finally
    FrmManFechamentoCaixa.Release;
  end;
end;

procedure TfrmManMapaMesaTouch.FinalizarMesas;
var
  vOrcamento: integer;
begin
  try
    Application.CreateForm(TfrmManVendaOrcamento, frmManVendaOrcamento);
    try
      if (frmManVendaOrcamento.ShowModal = mrOk) then
      begin
        vVenda := frmManVendaOrcamento.vIDOrcamento;
        Self.Visible := False;
        AbrirFormularioManutencao;
      end;
    finally
      FreeAndNil(frmManVendaOrcamento);
      Self.Visible := True;
    end
  except
    raise Exception.Create('Erro ao importar a Mesa/Comanda.');
  end;
end;

procedure TfrmManMapaMesaTouch.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Shift = [ssCtrl]) and (Key = Ord('R'))) then
  begin
    if (UClassOrcamento.VerificarPermissao('Sangria')) then
      EmitirSuprimentoSangria('R');
    Exit;
  end;

  if ((Shift = [ssCtrl]) and (Key = Ord('S'))) then
  begin
    if (UClassOrcamento.VerificarPermissao('Suprimento')) then
      EmitirSuprimentoSangria('S');
    Exit;
  end;

  if ((Shift = [ssCtrl]) and (Key = Ord('F'))) then
  begin
    FechamentodeCaixa1Click(Sender);
    Exit;
  end;

  if (Key = VK_F1) then
  begin
    F1Configurao1Click(Sender);
    Exit;
  end;

  if (Key = VK_F2) then
  begin
    btnNovoClick(Sender);
    Exit;
  end;

  if (Key = VK_F6) then
  begin
    btnOpcoes.Click;
    Exit;
  end;

  if (Key = VK_F7) then
  begin
    btnBalcaoClick(Sender);
    Exit;
  end;

  if (Key = VK_F8) then
  begin
    F8Imprimir1Click(Sender);
    Exit;
  end;

  if (Key = VK_F9) then
  begin
    btnNFCeClick(Sender);
    Exit;
  end;

  if (Key = VK_F10) then
  begin
    F10Grafico1Click(Sender);
    Exit;
  end;

  if (Key = VK_F11) then
  begin
    F11CancelaVenda1Click(Sender);
    Exit;
  end;

  if ((Shift = [ssCtrl]) and (Key = Ord('C'))) then
  begin
    btnTrocarClick(Sender);
    Exit;
  end;
end;

procedure TfrmManMapaMesaTouch.FormShow(Sender: TObject);
begin
  inherited;
  Self.WindowState := wsMaximized;

  UClassOrcamento.CarregarConfiguracaoECF;

  if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
    vSerieNFCe := DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger;

  UClassOrcamento.AbrirQueryListaOrcamentoTouch();
  UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);

  ConfigurarTelaTouch;

  pnlNFCe.Visible := False;

  ZerarTempo;
  edtNumero.SetFocus;
  vConsumindo := DMOrcamento.fdqryTB_ECFECF_TEMPO_CONSUMINDO.AsInteger;
  vOciosa := (DMOrcamento.fdqryTB_ECFECF_TEMPO_PERDIDA.AsInteger - DMOrcamento.fdqryTB_ECFECF_TEMPO_CONSUMINDO.AsInteger);
  vPerdida := DMOrcamento.fdqryTB_ECFECF_TEMPO_PERDIDA.AsInteger;
  pgcManutencaoChange(Self);
end;

procedure TfrmManMapaMesaTouch.imgMesaClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdMesaClick(Sender);
end;

procedure TfrmManMapaMesaTouch.lblMesaInformacaoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdMesaClick(Sender);
end;

procedure TfrmManMapaMesaTouch.mniConfigurarTela1Click(Sender: TObject);
var
  vTipoConfig: string;
begin
  inherited;
  Application.CreateForm(TfrmManConfiguraTelaTouch, frmManConfiguraTelaTouch);
  try
    frmManConfiguraTelaTouch.ShowModal;
  finally
    FreeAndNil(frmManConfiguraTelaTouch);
  end;
  ConfigurarTelaTouch;
end;

procedure TfrmManMapaMesaTouch.MostrarMensagem();
begin
  pnlNFCe.Visible := True;
  pnlNFCe.top := (self.Height div 2) - (pnlNFCe.height div 2);
  pnlNFCe.left := (self.Width div 2) - (pnlNFCe.width div 2);
  dbctrlgrdMesa.Refresh;
  pnlNFCe.Refresh;
end;

procedure TfrmManMapaMesaTouch.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsNFCe') then
    btnAlterar.Enabled := True
  else
    btnAlterar.Enabled := False;
end;

procedure TfrmManMapaMesaTouch.tmrDataHoraTimer(Sender: TObject);
begin
  inherited;
  //Mostra horas
  statPrincipal.Panels[0].Text := 'Data: ' + DateToStr(getDate) + '  -  Hora: ' + TimeToStr(getNow);
  //Se atualização estiver configurado
  if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    if (vTimePreparacao > STrToTime('00:00:00')) then
    begin
      vTimePreparacao := vTimePreparacao - StrToTime('00:00:01');
      statPrincipal.Panels[1].Text := 'Próxima atualização ' + TimeToStr(vTimePreparacao);
      if (TimeToStr(vTimePreparacao) = '00:00:00') then
      begin
        AtualizarMesas;
        ZerarTempo;
      end;
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.ZerarTempo;
begin
  vTimePreparacao := StrToTime('00:00:' + FormatFloat('00', DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger));
end;

procedure TfrmManMapaMesaTouch.TransferenciaMesas;
begin
  Application.CreateForm(TfrmManTransferenciaMesa, frmManTransferenciaMesa);
  try
    frmManTransferenciaMesa.ShowModal
  finally
    FreeAndNil(frmManTransferenciaMesa);
  end;

//  Application.CreateForm(TfrmManTransferenciaMesaAntiga, frmManTransferenciaMesaAntiga);
//  try
//    frmManTransferenciaMesaAntiga.ShowModal
//  finally
//    FreeAndNil(frmManTransferenciaMesaAntiga);
//  end;

end;

procedure TfrmManMapaMesaTouch.TransmitirNFCe(pIdOrcamento, pNFCe: Integer;
  pLote, pAcaoNota: string);
var
  vAberturaNF: TParametro;
begin
  try
    vIdNFCe := UClassOrcamento.GerarNotaFiscal(pIdOrcamento,
                                               pNFCe,
                                               vSerieNFCe,
                                               pAcaoNota);

    vAberturaNF.pInteger01 := vIdNFCe;
    vAberturaNF.pString10 := pLote;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'NFE', vAberturaNF);
    UClassNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaNF);
    FrmManNotaFiscalEmitida.btnGerarClick(nil);

    //se não tiver pedindo pra transmitir ao gravar ele passa aqui
    //se não, tem uma condição no botão f2
    if (DMOrcamento.fdqryTB_ECFECF_PRE_VENDA.AsString <> 'D') then
    begin
      if (UClassOrcamento.RetornaStatusUltimaNFCe(vIdNFCe) = 'T') then
      begin
        if (UClassOrcamento.VerificarSeOrcamentoTemPgto(pIdOrcamento, 'PZ') > 0) then
        begin
          if (MessageDlg('Deseja Imprimir Notinhas do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
            UClassOrcamento.GerarReimpressãoPromissoria(pIdOrcamento);
        end;
      end;
    end;
  finally
    vAberturaNF.pInteger01 := 0;
    vAberturaNF.pInteger03 := 0;
    FrmManNotaFiscalEmitida.Release;
    if not(FrmLoadingNFe = nil) then
      FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

end.
