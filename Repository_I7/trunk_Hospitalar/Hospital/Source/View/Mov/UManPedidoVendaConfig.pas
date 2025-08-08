unit UManPedidoVendaConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.ExtDlgs, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  cxCheckBox, System.IniFiles, System.StrUtils, Vcl.Menus, cxButtons;

type
  TFrmManPedidoVendaConfig = class(TFrmManPadrao)
    grpConfiguracoes: TGroupBox;
    Label4: TLabel;
    Label8: TLabel;
    dbcbbPVC_TIPO_ACRESCIMO_ITEM: TJvDBComboBox;
    dbcbbPVC_TIPO_DESCONTO_ITEM: TJvDBComboBox;
    grpImpressao: TGroupBox;
    dbcbbPVC_TIPO_IMPRESSAO: TJvDBComboBox;
    dbedtPVC_ARQUIVO_IMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    lbl6: TLabel;
    dlgOpenPicPicture: TOpenPictureDialog;
    dbcbbPVC_ORDEM_ITENS_IMP: TJvDBComboBox;
    Label3: TLabel;
    Label11: TLabel;
    Label2: TLabel;
    dbcbbPVC_ENVIA_DESCONTO_NOTA: TJvDBComboBox;
    dbcbbPVC_RECALCULAR_FORMA_PAGTO: TJvDBComboBox;
    dbcbbPVC_TIPO_FRETE: TJvDBComboBox;
    lbl7: TLabel;
    lbl8: TLabel;
    chckPVC_DESTACA_TRANSPORTADOR_NF: TcxDBCheckBox;
    chckPVC_GERAR_OP: TcxDBCheckBox;
    chckPVC_IMPORTAR_ITENS: TcxDBCheckBox;
    chckPVC_ENTREGAR_PARCIAL: TcxDBCheckBox;
    chckPVC_BLOQUEAR_FINANCEIRO: TcxDBCheckBox;
    chckPVC_BLOQUEAR_ESTOQUE: TcxDBCheckBox;
    dbchkPVC_OCULTAR_EMPRESA: TcxDBCheckBox;
    chckPVC_MOSTRAR_IMPRESSAO: TcxDBCheckBox;
    dbcbbPVC_MODELO_ETIQUETA: TJvDBComboBox;
    grpVolume: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    dbedtPVC_ESPECIE: TcxDBTextEdit;
    dbedtPVC_MARCA: TcxDBTextEdit;
    dbedtPVC_NUMERACAO: TcxDBTextEdit;
    chkTodosPedidos: TcxCheckBox;
    chkFiltrarUsuario: TcxCheckBox;
    Label1: TLabel;
    dbedtPVC_PERCENTUAL_AJUSTE: TJvDBCalcEdit;
    dbedtPVC_COPIAS: TJvDBCalcEdit;
    dbcbbPVC_TIPO_FOLHA: TJvDBComboBox;
    chckPVC_INCLUIR_TABELA_SEM_ITEM: TcxDBCheckBox;
    chckPVC_ALTERAR_TABELA_NO_ITEM: TcxDBCheckBox;
    chckPVC_VENDA_MENOR_CUSTO: TcxDBCheckBox;
    chckPVC_VALIDAR_FINANCA_GRAVAR: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    dbcbbPVC_VERSAO_TABLET: TJvDBComboBox;
    Label7: TLabel;
    chckPVC_ALTERA_DESCRICAO_ITEM: TcxDBCheckBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
    procedure chkTodosPedidosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaConfig: TFrmManPedidoVendaConfig;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda, UClassGlobal;

procedure TFrmManPedidoVendaConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TFrmManPedidoVendaConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPedidoVenda.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.btnConfirmarClick(Sender: TObject);
Var ArqINI : String ;
    INI : TIniFile;
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração do Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPedidoVenda.FinalizarCadastroConf('CON');

    ArqINI := (ExtractFilePath(Application.ExeName) + '\Conf.ini');

    INI := TIniFile.Create(ArqINI);
    try
      INI.WriteString('PEDIDO VENDA','MostrarTodos', IfThen(chkTodosPedidos.Checked = True, 'S', 'N'));
      INI.WriteString('PEDIDO VENDA','FiltrarPorUsuario', IfThen(chkFiltrarUsuario.Checked = True, 'S', 'N'));
    finally
      INI.Free ;
    end;

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaConfig.chkTodosPedidosClick(Sender: TObject);
begin
  inherited;
  chkFiltrarUsuario.Enabled := chkTodosPedidos.Checked = True;
  if (chkTodosPedidos.Checked = False) then
  begin
    chkFiltrarUsuario.Checked := False;
    chkFiltrarUsuario.Enabled := False;
  end;
end;

procedure TFrmManPedidoVendaConfig.FormShow(Sender: TObject);
var
  ArquivoINI : TIniFile;
  vFiltrarTodosPedidos, vFiltrarUsuario: string;
begin
  inherited;
  try
    UClassPedidoVenda.IniciarCadastroConf();

    ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Conf.INI');
    try
      vFiltrarTodosPedidos := ArquivoINI.ReadString('PEDIDO VENDA', 'MostrarTodos', 'N');
      vFiltrarUsuario := ArquivoINI.ReadString('PEDIDO VENDA', 'FiltrarPorUsuario', 'N');
    finally
      ArquivoINI.Free;
    end;

    chkTodosPedidos.Checked := (vFiltrarTodosPedidos = 'S');
    chkFiltrarUsuario.Checked := (vFiltrarUsuario = 'S');

    if (chkTodosPedidos.Checked = False) then
    begin
      chkFiltrarUsuario.Checked := False;
      chkFiltrarUsuario.Enabled := False;
    end;

    dbcbbPVC_TIPO_IMPRESSAO.ItemIndex := 1;
    dbcbbPVC_MODELO_ETIQUETA.ItemIndex := 1;

    dbedtPVC_ARQUIVO_IMPRESSAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
