unit FrmPrincipalDS;

interface

uses
  Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.AppEvnts, Vcl.StdCtrls, IdHTTPWebBrokerBridge, Web.HTTPApp,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait,
  Data.DB, FireDAC.Comp.Client, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Stan.StorageBin, FireDAC.Stan.StorageJSON, Vcl.Buttons, inifiles,
  Vcl.ExtCtrls, System.ImageList, Vcl.ImgList, Vcl.Grids, Vcl.DBGrids,
  FireDAC.Stan.StorageXML, Vcl.ComCtrls, Vcl.Menus, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdExplicitTLSClientServerBase,
  IdFTP, IdHTTP, JPEG, REST.Response.Adapter, System.JSON, MMSystem, Vcl.Mask;

type
  TFrmServidor = class(TForm)
    FDStanStorageJSONLink1: TFDStanStorageJSONLink;
    FDStanStorageBinLink1: TFDStanStorageBinLink;
    TB_PEDIDO_VENDA_ITEM: TFDQuery;
    TB_PEDIDO_VENDA: TFDQuery;
    FDMemCliente: TFDMemTable;
    FDMemPedidos: TFDMemTable;
    FDMemResult: TFDMemTable;
    FDMemResultidClient: TIntegerField;
    FDMemResultidServidor: TIntegerField;
    FDMemResultMensagem: TStringField;
    Up: TFDConnection;
    qryDados: TFDQuery;
    TB_SEQUENCIAL: TFDQuery;
    TB_SEQUENCIALSEQ_EMPRESA: TIntegerField;
    TB_SEQUENCIALSEQ_TABELA: TStringField;
    TB_SEQUENCIALSEQ_SEQUENCIAL: TIntegerField;
    TB_PESSOA: TFDQuery;
    ODFB: TOpenDialog;
    ImageList1: TImageList;
    TB_EMPRESA: TFDQuery;
    TB_PEDIDO_VENDA_PARCELA: TFDQuery;
    Log: TMemo;
    Label7: TLabel;
    FDStanStorageXMLLink1: TFDStanStorageXMLLink;
    Panel1: TPanel;
    tmrAbrir: TTimer;
    tmrMin: TTimer;
    BitBtn5: TBitBtn;
    DsQryPessoas: TDataSource;
    qry_Pessoas: TFDQuery;
    qry_PessoasPES_ID: TIntegerField;
    qry_PessoasPES_RSOCIAL_NOME: TStringField;
    qry_PessoasPES_FANTASIA_APELIDO: TStringField;
    qry_PessoasPES_CNPJ_CPF: TStringField;
    qry_PessoasPES_IE_RG: TStringField;
    qry_PessoasPES_ENDERECO: TStringField;
    qry_PessoasPES_COMPLEMENTO: TStringField;
    qry_PessoasPES_NUMERO: TStringField;
    qry_PessoasPES_BAIRRO: TStringField;
    qry_PessoasPES_CELULAR: TStringField;
    qry_PessoasPES_SELECIONADO: TStringField;
    qry_PessoasCID_NOME: TStringField;
    PopupMenu1: TPopupMenu;
    AbrirScravUP1: TMenuItem;
    AbrirWhatsAPPWEB1: TMenuItem;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    BitBtn2: TBitBtn;
    GroupBox1: TGroupBox;
    BitBtn3: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn4: TBitBtn;
    GroupBox2: TGroupBox;
    TabSheet2: TTabSheet;
    EditPort: TEdit;
    CheckBox2: TCheckBox;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Label4: TLabel;
    Edit4: TEdit;
    Label3: TLabel;
    edtDBUP: TEdit;
    Label6: TLabel;
    Edit6: TEdit;
    Label5: TLabel;
    Edit5: TEdit;
    Label8: TLabel;
    CheckBox1: TCheckBox;
    edtPronto: TLabeledEdit;
    edtEntregar: TLabeledEdit;
    edtEntregue: TLabeledEdit;
    edtFinalizado: TLabeledEdit;
    edtGrupo1: TLabeledEdit;
    edtGrupo2: TLabeledEdit;
    BitBtn6: TBitBtn;
    SpeedButton1: TSpeedButton;
    FTP: TIdFTP;
    TB_PRODUTO: TFDQuery;
    TB_PRODUTOPRD_EMPRESA: TIntegerField;
    TB_PRODUTOPRD_ID: TIntegerField;
    TB_PRODUTOPRD_DESCRICAO: TStringField;
    TB_PRODUTOPRD_GRUPO: TIntegerField;
    TB_PRODUTOPRD_SUBGRUPO: TIntegerField;
    TB_PRODUTOPRD_UN_VENDA: TStringField;
    TB_PRODUTOPRD_PRECO_VENDA: TFMTBCDField;
    TB_PRODUTOPRD_FOTO: TStringField;
    TY: TTrayIcon;
    HTTP1: TIdHTTP;
    TabSheet3: TTabSheet;
    GroupBox3: TGroupBox;
    BitBtn9: TBitBtn;
    BitBtn10: TBitBtn;
    BitBtn8: TBitBtn;
    BitBtn7: TBitBtn;
    LogWeb: TMemo;
    FotosProdutos: TFDQuery;
    FotosProdutosPRD_ID: TIntegerField;
    FotosProdutosPRD_IMAGEM: TBlobField;
    FotosGrupos: TFDQuery;
    FotosProdutosPRD_DESCRICAO: TStringField;
    FotosGruposPGRU_ID: TIntegerField;
    FotosGruposPGRU_DESCRICAO: TStringField;
    FotosGruposPGRU_IMAGEM: TBlobField;
    JPedido: TFDMemTable;
    DSjPedido: TDataSource;
    TabSheet4: TTabSheet;
    DBGrid1: TDBGrid;
    btnBaixarPedidos: TBitBtn;
    Pedido: TFDMemTable;
    PedidoPEV_ID: TIntegerField;
    PedidoPEV_CLIENTE: TIntegerField;
    PedidoPEV_DT_LANCAMENTO: TDateField;
    PedidoPEV_STATUS: TStringField;
    PedidoPEV_VALOR_TOTAL: TFloatField;
    Label10: TLabel;
    PedidoNOME_CLIENTE: TStringField;
    btnReceberPedidos: TBitBtn;
    ButtonStart: TBitBtn;
    ButtonStop: TBitBtn;
    ButtonOpenBrowser: TBitBtn;
    BitBtn11: TBitBtn;
    BitBtn12: TBitBtn;
    BitBtn13: TBitBtn;
    BitBtn14: TBitBtn;
    FotosComplementos: TFDQuery;
    FotosComplementosCOM_ID: TIntegerField;
    FotosComplementosCOM_EMPRESA: TIntegerField;
    FotosComplementosCOM_DESCRICAO: TStringField;
    FotosComplementosCOM_STATUS: TStringField;
    FotosComplementosCOM_VALOR: TBCDField;
    FotosComplementosCOM_TIPO: TStringField;
    FotosComplementosCOM_IMAGEM: TBlobField;
    JComp: TFDMemTable;
    TB_COMPLEMENTO: TFDQuery;
    TB_COMPLEMENTOCOM_ID: TIntegerField;
    BitBtn15: TBitBtn;
    BitBtn16: TBitBtn;
    lblStatusLoja: TLabel;
    edtLink: TLabeledEdit;
    N1: TMenuItem;
    AbrirLoja1: TMenuItem;
    FecharLoja1: TMenuItem;
    BitBtn17: TBitBtn;
    TmrBuscaPedido: TTimer;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    cbestoque: TComboBox;
    Label9: TLabel;
    BitBtn18: TBitBtn;
    CheckBox5: TCheckBox;
    Label11: TLabel;
    Label12: TLabel;
    edt_relatorio: TEdit;
    CheckBox6: TCheckBox;
    dias: TEdit;
    Label13: TLabel;
    hora: TMaskEdit;
    Label14: TLabel;
    Cobranca: TTimer;
    TB_RECEBIMENTO: TFDQuery;
    edtObs: TLabeledEdit;
    Label15: TLabel;
    edt_local: TEdit;
    BitBtn19: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure ApplicationEvents1Idle(Sender: TObject; var Done: Boolean);
    procedure BitBtn3Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure TYMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure tmrAbrirTimer(Sender: TObject);
    procedure tmrMinTimer(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure AbrirScravUP1Click(Sender: TObject);
    procedure AbrirWhatsAPPWEB1Click(Sender: TObject);
    procedure CheckBox1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure BitBtn10Click(Sender: TObject);
    procedure btnBaixarPedidosClick(Sender: TObject);
    procedure btnReceberPedidosClick(Sender: TObject);
    procedure ButtonStartClick(Sender: TObject);
    procedure ButtonStopClick(Sender: TObject);
    procedure ButtonOpenBrowserClick(Sender: TObject);
    procedure BitBtn11Click(Sender: TObject);
    procedure BitBtn12Click(Sender: TObject);
    procedure BitBtn13Click(Sender: TObject);
    procedure BitBtn14Click(Sender: TObject);
    procedure BitBtn15Click(Sender: TObject);
    procedure BitBtn16Click(Sender: TObject);
    procedure AbrirLoja1Click(Sender: TObject);
    procedure FecharLoja1Click(Sender: TObject);
    procedure BitBtn17Click(Sender: TObject);
    procedure CheckBox3MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure TmrBuscaPedidoTimer(Sender: TObject);
    procedure BitBtn18Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure CobrancaTimer(Sender: TObject);
    procedure CheckBox6Click(Sender: TObject);
    procedure edt_relatorioDblClick(Sender: TObject);
    procedure BitBtn19Click(Sender: TObject);
  private
    FServer: TIdHTTPWebBrokerBridge;
    procedure StartServer;
    function DesCriptografa(texto: string; chave: Integer): String;
    function HexToString(H: String): String;
    function AsciiToInt(Caracter: Char): Integer;
    function MacAddress: string;
    procedure ApagaRegistro(Raiz: string; chave, Valor: string);
    function WinVersion: string;
    procedure TerminateThreads;
    function EnviaProdutos(empresa: Integer): String;
    function FTPDirExists(DirName: String; IdFTPComp: TIdFTP): Boolean;

    function RetornaRegistros(query: String): String;
    function TrocaCaracterEspecial(aTexto: string; aLimExt: Boolean): string;
    procedure JsonToDataset(aDataset: TDataSet; aJSON: string);

    { Private declarations }
  public
    { Public declarations }
  var
    AUTOSTART, ENABLED, TIPOTELA, BLOQUEADO, SOMEICONE, MSGPRONTO, MSGENTREGAR,
      MSGENTREGUE, MSGFINALIZADO, DESCRICAOGRUPO1, DESCRICAOGRUPO2, DUASOPCOES,
      ROBO, TEMCOMPLEMENTO, empresa, NOMEEMPRESA, CNPJEMPRESA, LINKWEB, CELULAR,
      ESTOQUE, INATIVIDADE, MSGOBS, LOCALESTOQUE: string;

  end;

var
  FrmServidor: TFrmServidor;

const
  StringSet = [#33 .. #47, #58 .. #255, #46 .. #57];

implementation

{$R *.dfm}

uses
  Winapi.Windows, Winapi.ShellApi, Datasnap.DSSession, Registry, u_principal,
  u_principalSMS, uBotDAO, funcoes, UGeradorRelatorio, frm_relatorios, uMenu;

procedure TFrmServidor.ApplicationEvents1Idle(Sender: TObject;
  var Done: Boolean);
begin
  ButtonStart.ENABLED := not FServer.Active;
  ButtonStop.ENABLED := FServer.Active;
  EditPort.ENABLED := not FServer.Active;
end;

procedure TFrmServidor.BitBtn10Click(Sender: TObject);
var
  sResponse, sql: string;
  JSON: TStringlist;
  query: TFDQuery;
  total, paginas, paginaatual, resto: Integer;

begin
  FrmServidor.LogWeb.lines.clear;
  query := TFDQuery.create(Self);
  query.connection := Up;
  query.sql.Text := 'select count(*) as total from tb_prod_sub_grupo';
  query.open;
  total := query.FieldByName('total').AsInteger;
  query.Close;

  paginas := Trunc(total / 100);

  resto := total - (paginas * 100);

  paginaatual := 1;

  for paginaatual := 1 to paginas do
  begin
    JSON := TStringlist.create;

    sql := ' SELECT first 100 skip ' + inttostr((paginaatual * 100) - 100) +
      ' PSGR_EMPRESA, PSGR_ID, PSGR_DESCRICAO, PSGR_GRUPO , TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_SUB_GRUPO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PSGR_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));

    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add('Sem sub grupos a enviar para o servidor...');
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
        ' Enviando sub grupos para o servidor...');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postSubGrupos.php', 'json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
          ' Sub Grupos enviados com sucesso..');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;

  JSON := TStringlist.create;

  sql := ' SELECT FIRST ' + inttostr(resto) + ' SKIP ' + inttostr(paginas * 100)
    + ' PSGR_EMPRESA, PSGR_ID, PSGR_DESCRICAO, PSGR_GRUPO , TB_EMPRESA.EMP_CNPJ ';
  sql := sql +
    ' FROM TB_PROD_SUB_GRUPO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PSGR_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
    + empresa;

  JSON.clear;
  JSON.Add(RetornaRegistros(sql));

  try

    HTTP1.Request.ContentType := 'application/json';
    HTTP1.Request.CharSet := 'utf-8';

    LogWeb.lines.Add('Enviando restante sub grupos para o servidor...(' +
      inttostr(resto) + ')');

    try
      JSON.SaveToFile('json');
      sResponse := HTTP1.Post
        ('http://www.codigoup.com/delivery/api/postSubGrupos.php', 'json');

      // deletefile('json');

      LogWeb.lines.Add(sResponse);
      LogWeb.lines.Add('Restante de Sub Grupos enviados com sucesso..(' +
        inttostr(resto) + ')');

    except
      on E: Exception do
        LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
    end;

  finally
    JSON.Free();
    HTTP1.Disconnect;
  end;

end;

procedure TFrmServidor.BitBtn11Click(Sender: TObject);
var
  sResponse, sql: string;
  JSON: TStringlist;
  query: TFDQuery;
  total, paginas, paginaatual, resto: Integer;
begin
  FrmServidor.LogWeb.lines.clear;
  query := TFDQuery.create(Self);
  query.connection := Up;
  query.sql.Text := 'select count(*) as total from tb_complemento';
  query.open;
  total := query.FieldByName('total').AsInteger;
  query.Close;

  paginas := Trunc(total / 100);

  resto := total - (paginas * 100);

  paginaatual := 1;

  for paginaatual := 1 to paginas do
  begin
    JSON := TStringlist.create;
    sql := ' SELECT first 100 skip ' + inttostr((paginaatual * 100) - 100) +
      '  COM_ID, COM_EMPRESA, COM_DESCRICAO,  COM_STATUS, COM_VALOR, COM_TIPO, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = COM_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add('Sem complementos a enviar para o servidor...');
      exit;
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
        ' Enviando grupos para o servidor...');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postComplementos.php', 'Json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
          ' Complementos enviados com sucesso..');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;

  if resto > 0 then
  begin
    JSON := TStringlist.create;
    sql := ' SELECT first ' + inttostr(resto) + ' skip ' +
      inttostr(paginas * 100) +
      '  COM_ID, COM_EMPRESA, COM_DESCRICAO,  COM_STATUS, COM_VALOR, COM_TIPO, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = COM_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add('Sem complementos a enviar para o servidor...');
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add('Enviando restante dos complementos para o servidor...('
        + inttostr(resto) + ')');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postComplementos.php', 'Json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add('Restante de Complementos enviados com sucesso..(' +
          inttostr(resto) + ')');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;
end;

procedure TFrmServidor.BitBtn12Click(Sender: TObject);
var
  sResponse, sql: string;
  JSON: TStringlist;
  query: TFDQuery;
  total, paginas, paginaatual, resto: Integer;
begin
  FrmServidor.LogWeb.lines.clear;
  query := TFDQuery.create(Self);
  query.connection := Up;
  query.sql.Text := 'select count(*) as total from TB_MODO_PREPARADO';
  query.open;
  total := query.FieldByName('total').AsInteger;
  query.Close;

  paginas := Trunc(total / 100);

  resto := total - (paginas * 100);

  paginaatual := 1;

  for paginaatual := 1 to paginas do
  begin
    JSON := TStringlist.create;
    sql := ' SELECT first 100 skip ' + inttostr((paginaatual * 100) - 100) +
      '  TB_MODO_PREPARADO.*, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_MODO_PREPARADO inner join TB_EMPRESA on TB_EMPRESA.emp_id = MDP_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add('Sem complementos a enviar para o servidor...');
      exit;
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
        ' Enviando grupos para o servidor...');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postModosPreparo.php', 'Json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
          ' Complementos enviados com sucesso..');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;

  if resto > 0 then
  begin
    JSON := TStringlist.create;
    sql := ' SELECT first ' + inttostr(resto) + ' skip ' +
      inttostr(paginas * 100) + '  TB_MODO_PREPARADO.*, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_MODO_PREPARADO inner join TB_EMPRESA on TB_EMPRESA.emp_id = MDP_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add('Sem complementos a enviar para o servidor...');
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add('Enviando restante dos complementos para o servidor...('
        + inttostr(resto) + ')');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postModosPreparo.php', 'Json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add('Restante de Complementos enviados com sucesso..(' +
          inttostr(resto) + ')');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;
end;

procedure TFrmServidor.BitBtn13Click(Sender: TObject);
var
  sResponse, sql, sql2: string;
  JSON, JSON2: TStringlist;
  query: TFDQuery;
  total, paginas, paginaatual, resto: Integer;
begin
  FrmServidor.LogWeb.lines.clear;

  try
    JSON := TStringlist.create;
    JSON2 := TStringlist.create;

    try

      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add(' Apaganddo complementos do servidor...');

      sql2 := ' SELECT first 1 TB_EMPRESA.EMP_CNPJ  ';
      sql2 := sql2 + ' FROM TB_EMPRESA WHERE EMP_ID = ' + empresa;

      JSON2.clear;
      JSON2.Add(RetornaRegistros(sql2));

      JSON2.SaveToFile('json');
      sResponse := HTTP1.Post
        ('http://www.codigoup.com/delivery/api/deleteProdutoComplementos.php',
        'Json');
      deletefile('json');

      LogWeb.lines.Add(sResponse);
      LogWeb.lines.Add(' Complementos apagados com sucesso..');

      sql := ' SELECT first 1 ' +
        '  TB_PROD_COMPLEMENTO.*, TB_EMPRESA.EMP_CNPJ  ';
      sql := sql +
        ' FROM TB_PROD_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PCO_EMPRESA WHERE PCO_EMPRESA = '
        + empresa;

      JSON.clear;
      JSON.Add(RetornaRegistros(sql));

      if JSON.Text = '0' then
      begin
        LogWeb.lines.Add
          ('Sem complementos dos produtos a enviar para o servidor...');
        exit;
      end;

    except
      on E: Exception do
        LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
    end;

  finally
    JSON.Free();
    JSON2.Free();
    HTTP1.Disconnect;
  end;

  query := TFDQuery.create(Self);
  query.connection := Up;
  query.sql.Text :=
    'select count(*) as total from TB_PROD_COMPLEMENTO WHERE PCO_EMPRESA = '
    + empresa;
  query.open;
  total := query.FieldByName('total').AsInteger;
  query.Close;

  paginas := Trunc(total / 100);

  resto := total - (paginas * 100);

  paginaatual := 1;

  for paginaatual := 1 to paginas do
  begin
    JSON := TStringlist.create;
    sql := ' SELECT first 100 skip ' + inttostr((paginaatual * 100) - 100) +
      '  TB_PROD_COMPLEMENTO.*, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PCO_EMPRESA WHERE PCO_EMPRESA = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add
        ('Sem complementos dos produtos a enviar para o servidor...');
      exit;
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
        ' Enviando complementos dos produtos para o servidor...');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postProdutoComplementos.php',
          'Json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
          ' Complementos dos produtos enviados com sucesso..');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;

  if resto > 0 then
  begin
    JSON := TStringlist.create;
    sql := ' SELECT first ' + inttostr(resto) + ' skip ' +
      inttostr(paginas * 100) +
      '  TB_PROD_COMPLEMENTO.*, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PCO_EMPRESA WHERE PCO_EMPRESA = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add
        ('Sem complementos dos produtos a enviar para o servidor...');
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add
        ('Enviando restante dos complementos dos produtos para o servidor...(' +
        inttostr(resto) + ')');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postProdutoComplementos.php',
          'Json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add
          ('Restante de complementos dos produtos enviados com sucesso..(' +
          inttostr(resto) + ')');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
    end;

  end;
end;

procedure TFrmServidor.BitBtn14Click(Sender: TObject);
var
  sResponse, sql: string;
  JSON: TStringlist;
  query: TFDQuery;
  total, paginas, paginaatual, resto: Integer;
begin
  FrmServidor.LogWeb.lines.clear;
  try

    JSON := TStringlist.create;

    sql := ' SELECT first 1 ' + '  TB_EMPRESA.EMP_CNPJ  ';
    sql := sql + ' FROM TB_EMPRESA  WHERE EMP_ID = ' + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));

    HTTP1.Request.ContentType := 'application/json';
    HTTP1.Request.CharSet := 'utf-8';

    LogWeb.lines.Add(' Apagando modos de preparo do servidor...');

    try
      JSON.SaveToFile('json');
      sResponse := HTTP1.Post
        ('http://www.codigoup.com/delivery/api/deleteProdutoModosPreparo.php',
        'Json');
      deletefile('json');

      LogWeb.lines.Add(sResponse);
      LogWeb.lines.Add(' Modos de preparo apagados com sucesso..');

    except
      on E: Exception do
        LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
    end;

    sql := ' SELECT first 1 ' +
      '  TB_PROD_MODO_PREPARO.*, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_MODO_PREPARO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PRMP_EMPRESA WHERE PRMP_EMPRESA = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));

    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add
        ('Sem modos de preparo dos produtos a enviar para o servidor...');
      exit;
    end;

  finally
    JSON.Free();
    HTTP1.Disconnect;
  end;

  query := TFDQuery.create(Self);
  query.connection := Up;
  query.sql.Text :=
    'select count(*) as total from TB_PROD_MODO_PREPARO WHERE PRMP_EMPRESA = '
    + empresa;
  query.open;
  total := query.FieldByName('total').AsInteger;
  query.Close;

  paginas := Trunc(total / 100);

  resto := total - (paginas * 100);

  paginaatual := 1;

  for paginaatual := 1 to paginas do
  begin
    JSON := TStringlist.create;
    sql := ' SELECT first 100 skip ' + inttostr((paginaatual * 100) - 100) +
      '  TB_PROD_MODO_PREPARO.*, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_MODO_PREPARO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PRMP_EMPRESA WHERE PRMP_EMPRESA = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add
        ('Sem modos de preparo dos produtos a enviar para o servidor...');
      exit;
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
        ' Enviando grupos para o servidor...');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postProdutoModosPreparo.php',
          'Json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
          ' Grupos enviados com sucesso..');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;

  if resto > 0 then
  begin
    JSON := TStringlist.create;
    sql := ' SELECT first ' + inttostr(resto) + ' skip ' +
      inttostr(paginas * 100) +
      '  TB_PROD_MODO_PREPARO.*, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_MODO_PREPARO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PRMP_EMPRESA WHERE PRMP_EMPRESA = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add
        ('Sem modos de preparo dos produtos a enviar para o servidor...');
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add
        ('Enviando restante dos modos de preparo dos produtos para o servidor...('
        + inttostr(resto) + ')');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postProdutoModosPreparo.php',
          'Json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add
          ('Restante de modos de preparo dos produtos enviados com sucesso..(' +
          inttostr(resto) + ')');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;
end;

procedure TFrmServidor.BitBtn15Click(Sender: TObject);
var
  sResponse, sql: string;
  JSON: TStringlist;
begin
  try
    HTTP1.Request.ContentType := 'application/json';
    HTTP1.Request.CharSet := 'utf-8';

    LogWeb.lines.Add(' Abrindo Loja...');

    try
      TB_EMPRESA.open;
      JSON := TStringlist.create;
      JSON.Add(CNPJEMPRESA);
      TB_EMPRESA.Close;

      JSON.SaveToFile('json');
      sResponse := HTTP1.Post
        ('http://www.codigoup.com/delivery/api/postAbreLoja.php', 'Json');
      deletefile('json');

      LogWeb.lines.Add(sResponse);

      LogWeb.lines.Add('**************************');
      LogWeb.lines.Add('*Loja Aberta com sucesso!*');
      LogWeb.lines.Add('**************************');

      lblStatusLoja.Caption := 'Loja Aberta';
      lblStatusLoja.Font.Color := clgreen;

      if CheckBox3.Checked then
        TmrBuscaPedido.ENABLED := true;

    except
      on E: Exception do
      begin
        LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
        lblStatusLoja.Caption := 'Loja Fechada';
        lblStatusLoja.Font.Color := clred;
      end;
    end;

  finally
    JSON.Free();
    HTTP1.Disconnect;
  end;

end;

procedure TFrmServidor.BitBtn16Click(Sender: TObject);
var
  sResponse, sql: string;
  JSON: TStringlist;
begin
  try
    HTTP1.Request.ContentType := 'application/json';
    HTTP1.Request.CharSet := 'utf-8';

    LogWeb.lines.Add(' Fechando Loja...');

    try

      JSON := TStringlist.create;
      JSON.Add(CNPJEMPRESA);

      JSON.SaveToFile('json');
      sResponse := HTTP1.Post
        ('http://www.codigoup.com/delivery/api/postFechaLoja.php', 'Json');
      deletefile('json');

      LogWeb.lines.Add(sResponse);

      LogWeb.lines.Add('**************************');
      LogWeb.lines.Add('*Loja Fechada com sucesso!*');
      LogWeb.lines.Add('**************************');

      lblStatusLoja.Caption := 'Loja Fechada';
      lblStatusLoja.Font.Color := clred;

      TmrBuscaPedido.ENABLED := false;

    except
      on E: Exception do
      begin
        LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
        lblStatusLoja.Caption := 'Loja Aberta';
        lblStatusLoja.Font.Color := clgreen;
      end;
    end;

  finally
    JSON.Free();
    HTTP1.Disconnect;
  end;

end;

procedure TFrmServidor.BitBtn17Click(Sender: TObject);
var
  sResponse, sql: string;
  JSON: TStringlist;
begin
  FrmServidor.LogWeb.lines.clear;
  JSON := TStringlist.create;
  sql := '  select TB_ESPECIE_MOEDA.*, TB_EMPRESA.emp_cnpj from TB_ESPECIE_MOEDA inner join tb_empresa on tb_empresa.emp_id = '
    + empresa;

  JSON.clear;
  JSON.Add(RetornaRegistros(sql));
  if JSON.Text = '0' then
  begin
    LogWeb.lines.Add('Sem Formas de Pagamento a enviar para o servidor...');
    exit;
  end;

  try
    HTTP1.Request.ContentType := 'application/json';
    HTTP1.Request.CharSet := 'utf-8';

    LogWeb.lines.Add(' Enviando Formas de Pagamento para o servidor...');

    try
      JSON.SaveToFile('json');
      sResponse := HTTP1.Post
        ('http://www.codigoup.com/delivery/api/postFormas.php', 'Json');
      deletefile('json');

      LogWeb.lines.Add(sResponse);
      LogWeb.lines.Add(' Formas de Pagamento enviadas com sucesso..');
    except
      on E: Exception do
        LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
    end;

  finally
    JSON.Free();
    HTTP1.Disconnect;
  end;

end;

procedure TFrmServidor.BitBtn18Click(Sender: TObject);
var
  sResponse, sql: string;
  JSON: TStringlist;
begin
  FrmServidor.LogWeb.lines.clear;
  JSON := TStringlist.create;
  sql := '  select TB_REGIAO.*, TB_EMPRESA.emp_cnpj from TB_REGIAO inner join tb_empresa on tb_empresa.emp_id = '
    + empresa;

  JSON.clear;
  JSON.Add(RetornaRegistros(sql));
  if JSON.Text = '0' then
  begin
    LogWeb.lines.Add('Sem Regiões para enviar ao servidor...');
    exit;
  end;

  try
    HTTP1.Request.ContentType := 'application/json';
    HTTP1.Request.CharSet := 'utf-8';

    LogWeb.lines.Add(' Enviando Regies para o servidor...');

    try
      JSON.SaveToFile('json');
      sResponse := HTTP1.Post
        ('http://www.codigoup.com/delivery/api/postRegioes.php', 'Json');
      deletefile('json');

      LogWeb.lines.Add(sResponse);
      LogWeb.lines.Add(' Regiões enviadas com sucesso..');
    except
      on E: Exception do
        LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
    end;

  finally
    JSON.Free();
    HTTP1.Disconnect;
  end;

end;

procedure TFrmServidor.BitBtn19Click(Sender: TObject);
begin
frmMenu.showmodal;
end;

procedure TFrmServidor.ButtonOpenBrowserClick(Sender: TObject);
var
  LURL: string;
begin
  StartServer;
  LURL := Format('http://localhost:%s', [EditPort.Text]);
  ShellExecute(0, nil, PChar(LURL), nil, nil, SW_SHOWNOACTIVATE);
end;

procedure TFrmServidor.ButtonStopClick(Sender: TObject);
begin
  TerminateThreads;
  FServer.Active := false;
  FServer.Bindings.clear;
  ButtonStart.ENABLED := true;
  ButtonStop.ENABLED := false;
  TY.IconIndex := 1;

end;

procedure TFrmServidor.btnBaixarPedidosClick(Sender: TObject);
var
  sResponse, sComp: string;
begin
  try
    TEMCOMPLEMENTO := 'N';

    LogWeb.lines.Add('Buscando pedidos novos... ');
    HTTP1.Request.ContentType := 'application/json';
    HTTP1.Request.CharSet := 'utf-8';

    sResponse := HTTP1.Get
      ('http://codigoup.com/delivery/api/getPedidosAbertos.php?empresa=' +
      CNPJEMPRESA);

    TB_COMPLEMENTO.Close;
    TB_COMPLEMENTO.open;

    if TB_COMPLEMENTO.RecordCount > 0 then
      sComp := HTTP1.Get
        ('http://codigoup.com/delivery/api/getPedidosAbertosComp.php?empresa=' +
        CNPJEMPRESA);

    HTTP1.Disconnect;

    TB_COMPLEMENTO.Close;

    if length(trim(sResponse)) > 10 then
    begin
      JPedido.Free;
      JPedido := TFDMemTable.create(Self);
      JsonToDataset(JPedido, sResponse);
      JPedido.First;
      while not JPedido.Eof do
      begin
        if not Pedido.Locate('PEV_ID', JPedido.FieldByName('PEV_ID')
          .AsString, []) then
        begin
          Pedido.Insert;
          PedidoPEV_ID.Value := JPedido.FieldByName('PEV_ID').Value;
          PedidoPEV_CLIENTE.Value := JPedido.FieldByName('PEV_CLIENTE').Value;
          PedidoPEV_DT_LANCAMENTO.ASDATETIME :=
            JPedido.FieldByName('PEV_DT_LANCAMENTO').ASDATETIME;
          PedidoPEV_STATUS.Value := JPedido.FieldByName('PEV_STATUS').Value;
          PedidoPEV_VALOR_TOTAL.AsString :=
            StringReplace(JPedido.FieldByName('PEV_VALOR_TOTAL').AsString,
            '.', ',', []);
          PedidoNOME_CLIENTE.Value := JPedido.FieldByName('USU_NOME').Value;
          Pedido.Post;
        end;
        JPedido.Next;
      end;
      Pedido.First;

      if length(trim(sComp)) > 10 then
      begin
        JComp.Free;
        JComp := TFDMemTable.create(Self);
        JsonToDataset(JComp, sComp);
        JComp.First;
        TEMCOMPLEMENTO := 'S';
      end
      else
        LogWeb.lines.Add('Sem complementos nos novos pedidos... ');

    end
    else
      LogWeb.lines.Add(DateTimeToStr(Now) + ' Sem pedidos novos... ');

  except
    LogWeb.lines.Add(DateTimeToStr(Now) +
      ' - Erro ao buscar pedidos novos... ');
  end;
end;

procedure TFrmServidor.btnReceberPedidosClick(Sender: TObject);
var
  pedidos_entregues: TStringlist;
  sResponse, pedidos: string;

begin
  if Pedido.RecordCount > 0 then
  begin
    BotDAO.SalvarPedidoWeb;

    pedidos_entregues := TStringlist.create;
    pedidos := '';
    Pedido.First;
    while not Pedido.Eof do
    begin
      if pedidos = '' then
        pedidos := PedidoPEV_ID.AsString
      else
        pedidos := pedidos + ', ' + PedidoPEV_ID.AsString;
      Pedido.Next;
    end;
    HTTP1.Request.ContentType := 'application/text';
    HTTP1.Request.CharSet := 'utf-8';

    pedidos_entregues.Text := pedidos;
    pedidos_entregues.SaveToFile('text');
    sResponse := HTTP1.Post
      ('http://www.codigoup.com/delivery/api/postStatusPedido.php', 'text');
    deletefile('text');

    pedidos_entregues.Free;
    LogWeb.lines.Add('Pedidos recebidos com sucesso:' + pedidos);

    Pedido.First;
    while not Pedido.Eof do
    begin
      Pedido.Delete;
    end;

    if fileexists('alerta.wav') then
      SndPlaySound('alerta.wav', SND_ASYNC);

  end;

end;

procedure TFrmServidor.BitBtn1Click(Sender: TObject);
begin
  // FrmWhastUP.Show;
  if not FrmScravUP.Inject1.Auth(false) then
    FrmScravUP.Inject1.Disconnect;

  try
    begin
      tmrAbrir.ENABLED := true;
      FrmScravUP.Inject1.Config.AUTOSTART := true;
    end;
  Except
    MessageBox(0, 'Desconectando... tente novamente em instantes...', 'Atenção',
      mb_OK + MB_ICONEXCLAMATION);
  end;
end;

procedure TFrmServidor.BitBtn2Click(Sender: TObject);
begin
  FrmWhastUP.Show;
end;

procedure TFrmServidor.BitBtn3Click(Sender: TObject);
var
  Data: TInifile;
begin

  Up.Connected := false;
  Up.Params.clear;
  Up.Params.Add('CharacterSet=WIN1252');
  Up.Params.Add('Port=' + Edit4.Text);

  if Edit1.Text = '' then
    Up.Params.Database := edtDBUP.Text
  else
    Up.Params.Database := Edit1.Text + ':' + edtDBUP.Text;

  Up.Params.UserName := Edit5.Text;
  Up.Params.Password := Edit6.Text;
  Up.Params.DriverID := 'FB';
  Up.Connected := true;
  ShowMessage('Conexão efetuada com sucesso');
  Up.Connected := false;

  Data := TInifile.create(ExtractFilePath(Application.exename) +
    'CONFIGWEBSERVER.ini');
  Data.WriteString('CONFIGURACAO', 'HOST', Edit1.Text);
  Data.WriteString('CONFIGURACAO', 'PORTA', Edit4.Text);
  Data.WriteString('CONFIGURACAO', 'BANCO', edtDBUP.Text);
  Data.WriteString('CONFIGURACAO', 'USUARIO', Edit5.Text);
  Data.WriteString('CONFIGURACAO', 'SENHA', Edit6.Text);
  Data.WriteString('CONFIGURACAO', 'PORTADATASNAP', EditPort.Text);
  if CheckBox2.Checked then
    Data.WriteString('CONFIGURACAO', 'INICIALIZAR', 'S')
  ELSE
    Data.WriteString('CONFIGURACAO', 'INICIALIZAR', 'N');

  Data.Free; // Libera a memória

end;

procedure TFrmServidor.BitBtn4Click(Sender: TObject);
begin
  FrmScravUP.Show;
end;

procedure TFrmServidor.BitBtn5Click(Sender: TObject);
begin
  try
    if lblStatusLoja.Caption = 'Loja Aberta' then
    begin
      if MessageBox(0, 'Sua loja virtual está aberta deseja fechá-la?',
        'Atenção', mb_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) = ID_YES then
      begin
        BitBtn16.Click;
      end;
    end;

    TerminateThreads;
    FrmScravUP.Inject1.ShutDown;
    FServer.Active := false;
    FServer.Bindings.clear;
    ButtonStart.ENABLED := true;
    ButtonStop.ENABLED := false;
    Application.Terminate;
  except

  end;
end;

procedure TFrmServidor.BitBtn6Click(Sender: TObject);
var
  Data: TInifile;
begin

  Data := TInifile.create(ExtractFilePath(Application.exename) +
    'CONFIGWEBSERVER.ini');
  Data.WriteString('CONFIGURACAO', 'HOST', Edit1.Text);
  Data.WriteString('CONFIGURACAO', 'PORTA', Edit4.Text);
  Data.WriteString('CONFIGURACAO', 'BANCO', edtDBUP.Text);
  Data.WriteString('CONFIGURACAO', 'USUARIO', Edit5.Text);
  Data.WriteString('CONFIGURACAO', 'SENHA', Edit6.Text);
  Data.WriteString('CONFIGURACAO', 'PORTADATASNAP', EditPort.Text);

  Data.WriteString('CONFIGURACAO', 'ESTOQUE', cbestoque.Text);

  if CheckBox2.Checked then
    Data.WriteString('CONFIGURACAO', 'INICIALIZAR', 'S')
  ELSE
    Data.WriteString('CONFIGURACAO', 'INICIALIZAR', 'N');

  if CheckBox1.Checked then
  begin
    Data.WriteString('CONFIGURACAO', 'ROBO', 'S');
    ROBO := 'S';
    // FrmScravUP.gestor.OnInteracao := FrmScravUP.GestorInteracao
  end
  ELSE
  begin
    Data.WriteString('CONFIGURACAO', 'ROBO', 'N');
    ROBO := 'N';
    // FrmScravUP.gestor.OnInteracao := nil;
  end;

  Data.WriteString('CONFIGURACAO', 'MSGPRONTO', edtPronto.Text);
  Data.WriteString('CONFIGURACAO', 'MSGENTREGAR', edtEntregar.Text);
  Data.WriteString('CONFIGURACAO', 'MSGENTREGUE', edtEntregue.Text);
  Data.WriteString('CONFIGURACAO', 'MSGFINALIZADO', edtFinalizado.Text);
  Data.WriteString('CONFIGURACAO', 'MSGOBS', edtObs.Text);

  Data.WriteString('CONFIGURACAO', 'DIAS', dias.Text);
  Data.WriteString('CONFIGURACAO', 'HORA', hora.Text);

  Data.WriteString('CONFIGURACAO', 'DESCRICAOGRUPO1', edtGrupo1.Text);
  Data.WriteString('CONFIGURACAO', 'DESCRICAOGRUPO2', edtGrupo2.Text);
  Data.WriteString('CONFIGURACAO', 'LINKWEB', edtLink.Text);

  Data.WriteString('CONFIGURACAO', 'LOCALESTOQUE', edt_local.Text);

  Data.WriteString('CONFIGURACAO', 'RELATORIO', edt_relatorio.Text);

  Data.WriteString('CONFIGURACAO', 'DIAS', dias.Text);
  Data.WriteString('CONFIGURACAO', 'HORA', hora.Text);

  if CheckBox3.Checked then
  begin
    Data.WriteString('CONFIGURACAO', 'BUSCAPRECO', 'S');
  end
  ELSE
  begin
    Data.WriteString('CONFIGURACAO', 'BUSCAPRECO', 'N');
  end;

  if CheckBox4.Checked then
  begin
    Data.WriteString('CONFIGURACAO', 'BOASVINDAS', 'S');
  end
  ELSE
  begin
    Data.WriteString('CONFIGURACAO', 'BOASVINDAS', 'N');
  end;

  if CheckBox5.Checked then
  begin
    Data.WriteString('CONFIGURACAO', 'IMPRIMIRCHEGADA', 'S');
  end
  ELSE
  begin
    Data.WriteString('CONFIGURACAO', 'IMPRIMIRCHEGADA', 'N');
  end;

  if CheckBox6.Checked then
  begin
    Data.WriteString('CONFIGURACAO', 'COBRANCA', 'S');
  end
  ELSE
  begin
    Data.WriteString('CONFIGURACAO', 'COBRANCA', 'N');
  end;

  Data.Free; // Libera a memória

  MSGPRONTO := edtPronto.Text;

  MSGENTREGAR := edtEntregar.Text;

  MSGENTREGUE := edtEntregue.Text;

  MSGFINALIZADO := edtFinalizado.Text;

  DESCRICAOGRUPO1 := edtGrupo1.Text;

  DESCRICAOGRUPO2 := edtGrupo2.Text;

  LINKWEB := edtLink.Text;

  ShowMessage('Dados Salvos com sucesso e o sistema deve ser reiniciado!');
  // if ROBO = 'N' then
  Application.Terminate;
end;

procedure TFrmServidor.BitBtn7Click(Sender: TObject);
var
  query, querygrupo: TFDQuery;
  SR: TSearchRec;
  Origem, Destino: PWideChar;
  FileList: TStringlist;
  cnpj: string;
  Imagem: TJPEGImage;
  PastaExistente: Boolean;
  I, qtd: Integer;
  tipo: string;
  querytotal: TFDQuery;
  total, paginas, paginaatual, resto, restoproduto, restocomplemento: Integer;
begin

  FrmServidor.LogWeb.lines.clear;
  Imagem := TJPEGImage.create;
  FileList := TStringlist.create();

  query := TFDQuery.create(Self);
  query.connection := FrmServidor.Up;

  cnpj := CNPJEMPRESA;

  Origem := '';
  Destino := '';

  querytotal := TFDQuery.create(Self);
  querytotal.connection := Up;
  querytotal.sql.Text :=
    'select count(*) as total from tb_produto where PRD_EXPORTAR = ''S'' and prd_imagem is not null and prd_empresa = '
    + empresa;
  querytotal.open;
  total := querytotal.FieldByName('total').AsInteger;
  querytotal.Close;

  paginas := Trunc(total / 100);

  restoproduto := total - (paginas * 100);

  paginaatual := 1;
  If not FrmServidor.FTP.Connected Then
    FrmServidor.FTP.Connect;

  If FrmServidor.FTP.Connected Then
  Begin
    try
      FrmServidor.FTP.ChangeDir('/fotos/' + cnpj + '/');
    except
      FrmServidor.FTP.MakeDir('/fotos/' + cnpj + '/');
      FrmServidor.FTP.ChangeDir('/fotos/' + cnpj + '/');
    end;
  end;

  for paginaatual := 1 to paginas do
  begin
    FrmServidor.FTP.Disconnect;
    If not FrmServidor.FTP.Connected Then
      FrmServidor.FTP.Connect;
    FrmServidor.FTP.ChangeDir('/fotos/' + cnpj + '/');

    FotosProdutos.Close;
    FotosProdutos.sql.Text := 'select first 100 skip ' +
      inttostr((paginaatual * 100) - 100) +
      ' * from tb_produto where PRD_EXPORTAR = ''S'' and prd_imagem is not null and prd_empresa = '
      + empresa;
    FotosProdutos.open;

    qtd := FotosProdutos.RecordCount;
    FrmServidor.LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas)
      + ' Enviando fotos dos produtos ...');
    FrmServidor.LogWeb.lines.Add('');

    while not FotosProdutos.Eof do
    begin
      try
        tipo := 'P';
        FrmServidor.LogWeb.lines.Add(inttostr(FotosProdutos.recno) + '/100' +
          ' Enviando ... produto: ' + FotosProdutosPRD_ID.AsString + ' - ' +
          FotosProdutosPRD_DESCRICAO.AsString);

        Imagem.Assign(FotosProdutosPRD_IMAGEM);
        Imagem.SaveToFile(FotosProdutosPRD_ID.AsString + '.jpg');

        Origem := PChar(FotosProdutosPRD_ID.AsString + '.jpg');
        FrmServidor.FTP.Put(Origem);

        { FrmServidor.LogWeb.lines.Add('Produto: ' + FotosProdutosPRD_ID.AsString
          + ' - ' + query.FieldByName('PRD_DESCRICAO').AsString +
          'enviado com sucesso.');
        }
        if fileexists(PChar(FotosProdutosPRD_ID.AsString + '.jpg')) then
          deletefile(PChar(FotosProdutosPRD_ID.AsString + '.jpg'));

        FotosProdutos.Next;
        Application.ProcessMessages;

      Except
        On E: Exception do
        Begin
          if tipo = 'P' then
            Destino := PChar('fotos' + '\' + cnpj + '\' +
              FotosProdutos.FieldByName('PRD_ID').AsString + '.jpg');

          FrmServidor.LogWeb.lines.Add(TimeToStr(Now) + ' - ' +
            ' Falha no Envio ' + Destino);

          FotosProdutos.Next;
          Application.ProcessMessages;
        End;

      end;
    End;

  end;

  FotosProdutos.Close;
  FotosProdutos.sql.Text := 'select first ' + inttostr(restoproduto) + ' skip '
    + inttostr(paginas * 100) +
    ' * from tb_produto where PRD_EXPORTAR = ''S'' and prd_imagem is not null and prd_empresa = '
    + empresa;
  FotosProdutos.open;

  qtd := restoproduto;
  FrmServidor.LogWeb.lines.Add(' Enviando restante de fotos dos produtos ...(' +
    inttostr(restoproduto) + ')');
  FrmServidor.LogWeb.lines.Add('');

  FrmServidor.FTP.Disconnect;
  If not FrmServidor.FTP.Connected Then
    FrmServidor.FTP.Connect;
  FrmServidor.FTP.ChangeDir('/fotos/' + cnpj + '/');

  while not FotosProdutos.Eof do
  begin
    try
      FrmServidor.LogWeb.lines.Add(inttostr(FotosProdutos.recno) + '/' +
        inttostr(qtd) + ' Enviando ... produto: ' + FotosProdutosPRD_ID.AsString
        + ' - ' + FotosProdutosPRD_DESCRICAO.AsString);

      Imagem.Assign(FotosProdutosPRD_IMAGEM);
      Imagem.SaveToFile(FotosProdutosPRD_ID.AsString + '.jpg');

      // FotosProdutosPRD_IMAGEM.SaveToFile(FotosProdutosPRD_ID.AsString + '.jpg');

      Origem := PChar(FotosProdutosPRD_ID.AsString + '.jpg');
      FrmServidor.FTP.Put(Origem);

      { FrmServidor.LogWeb.lines.Add('Produto: ' + FotosProdutosPRD_ID.AsString +
        ' - ' + FotosProdutosPRD_DESCRICAO.AsString + 'enviado com sucesso.');
      }
      if fileexists(PChar(FotosProdutosPRD_ID.AsString + '.jpg')) then
        deletefile(PChar(FotosProdutosPRD_ID.AsString + '.jpg'));

      FotosProdutos.Next;
      Application.ProcessMessages;
    except

      FrmServidor.LogWeb.lines.Add(' Erro ao enviar produto: ' +
        FotosProdutosPRD_ID.AsString + ' - ' +
        FotosProdutosPRD_DESCRICAO.AsString);

      FotosProdutos.Next;
      Application.ProcessMessages;

    end;

  end;

  FotosGrupos.Close;
  FotosGrupos.sql.Text := 'select first 100 skip ' +
    inttostr((paginaatual * 100) - 100) +
    ' * from tb_prod_grupo where PGRU_IMAGEM is not null and PGRU_EMPRESA = '
    + empresa;
  FotosGrupos.open;

  qtd := FotosGrupos.RecordCount;
  FrmServidor.LogWeb.lines.Add('');
  FrmServidor.LogWeb.lines.Add('Enviando fotos dos grupos ...');
  FrmServidor.LogWeb.lines.Add('');

  Origem := '';
  Destino := '';

  querytotal := TFDQuery.create(Self);
  querytotal.connection := Up;
  querytotal.sql.Text :=
    'select count(*) as total from tb_prod_grupo where PGRU_IMAGEM is not null and PGRU_EMPRESA = '
    + empresa;
  querytotal.open;
  total := querytotal.FieldByName('total').AsInteger;
  querytotal.Close;

  paginas := Trunc(total / 100);

  resto := total - (paginas * 100);

  paginaatual := 1;
  for paginaatual := 1 to paginas do
  begin

    FrmServidor.FTP.Disconnect;
    If not FrmServidor.FTP.Connected Then
      FrmServidor.FTP.Connect;

    FrmServidor.FTP.ChangeDir('/fotos/' + cnpj + '/');

    FotosGrupos.Close;
    FotosGrupos.sql.Text := 'select first 100 skip ' +
      inttostr((paginaatual * 100) - 100) +
      ' from tb_prod_grupo where PGRU_IMAGEM is not null and PGRU_EMPRESA = '
      + empresa;
    FotosGrupos.open;

    FrmServidor.LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas)
      + ' Enviando fotos dos grupos ...');
    FrmServidor.LogWeb.lines.Add('');

    while not FotosGrupos.Eof do
    begin
      tipo := 'G';

      FrmServidor.LogWeb.lines.Add(inttostr(FotosGrupos.recno) + '/' +
        inttostr(100) + ' Enviando ... grupo: ' + FotosGruposPGRU_ID.AsString +
        ' - ' + FotosGruposPGRU_DESCRICAO.AsString);

      try
        FotosGruposPGRU_IMAGEM.SaveToFile('g' + FotosGruposPGRU_ID.AsString
          + '.jpg');

        Origem := PChar('g' + FotosGruposPGRU_ID.AsString + '.jpg');
        FrmServidor.FTP.Put(Origem);

        { FrmServidor.LogWeb.lines.Add('Grupo: ' + FotosGruposPGRU_ID.AsString +
          ' - ' + FotosGruposPGRU_DESCRICAO.AsString + 'enviado com sucesso.');
        }
        if fileexists(PChar('g' + FotosGruposPGRU_ID.AsString + '.jpg')) then
          deletefile(PChar('g' + FotosGruposPGRU_ID.AsString + '.jpg'));

        FotosGrupos.Next;
        Application.ProcessMessages;

      except
        FrmServidor.LogWeb.lines.Add(' Erro ao enviar grupo: ' +
          FotosGruposPGRU_ID.AsString + ' - ' +
          FotosGruposPGRU_DESCRICAO.AsString);

        FotosGrupos.Next;
        Application.ProcessMessages;

      end;

    end;

  end;

  FotosGrupos.Close;
  FotosGrupos.sql.Text := 'select first ' + inttostr(resto) + ' skip ' +
    inttostr(paginas * 100) +
    ' * from tb_prod_grupo where PGRU_IMAGEM is not null and PGRU_EMPRESA = '
    + empresa;
  // ShowMessage(FotosGrupos.sql.Text);
  FotosGrupos.open;

  qtd := FotosGrupos.RecordCount;
  FrmServidor.LogWeb.lines.Add('');
  FrmServidor.LogWeb.lines.Add('Enviando restante das fotos dos grupos ...(' +
    inttostr(resto) + ')');
  FrmServidor.LogWeb.lines.Add('');

  FrmServidor.FTP.Disconnect;
  If not FrmServidor.FTP.Connected Then
    FrmServidor.FTP.Connect;

  FrmServidor.FTP.ChangeDir('/fotos/' + cnpj + '/');

  while not FotosGrupos.Eof do
  begin
    try

      tipo := 'G';
      FrmServidor.LogWeb.lines.Add(inttostr(FotosGrupos.recno) + '/' +
        inttostr(qtd) + ' Enviando ... grupo: ' + FotosGruposPGRU_ID.AsString +
        ' - ' + FotosGruposPGRU_DESCRICAO.AsString);

      FotosGruposPGRU_IMAGEM.SaveToFile('g' + FotosGruposPGRU_ID.AsString
        + '.jpg');

      Origem := PChar('g' + FotosGruposPGRU_ID.AsString + '.jpg');
      FrmServidor.FTP.Put(Origem);

      { FrmServidor.LogWeb.lines.Add('Grupo: ' + FotosGruposPGRU_ID.AsString +
        ' - ' + FotosGruposPGRU_DESCRICAO.AsString + ' enviado com sucesso.');
      }
      if fileexists('g' + FotosGruposPGRU_ID.AsString + '.jpg') then
        deletefile(PChar('g' + FotosGruposPGRU_ID.AsString + '.jpg'));

      FotosGrupos.Next;
      Application.ProcessMessages;

    Except
      On E: Exception do
      Begin
        FrmServidor.LogWeb.lines.Add(' Erro enviando grupo: ' +
          FotosGruposPGRU_ID.AsString + ' - ' +
          FotosGruposPGRU_DESCRICAO.AsString);

        FotosGrupos.Next;
        Application.ProcessMessages;

      End;
    end;

  End;

  FotosComplementos.Close;
  FotosComplementos.open;

  qtd := FotosComplementos.RecordCount;
  FrmServidor.LogWeb.lines.Add('');
  FrmServidor.LogWeb.lines.Add('Enviando fotos dos complentos ...');
  FrmServidor.LogWeb.lines.Add('');

  Origem := '';
  Destino := '';

  querytotal := TFDQuery.create(Self);
  querytotal.connection := Up;
  querytotal.sql.Text :=
    'select count(*) as total from TB_COMPLEMENTO where COM_IMAGEM is not null and COM_EMPRESA = '
    + empresa;
  querytotal.open;
  total := querytotal.FieldByName('total').AsInteger;
  querytotal.Close;

  FrmServidor.FTP.Disconnect;
  If not FrmServidor.FTP.Connected Then
    FrmServidor.FTP.Connect;

  FrmServidor.FTP.ChangeDir('/fotos/' + cnpj + '/');

  FotosComplementos.Close;
  FotosComplementos.open;

  FrmServidor.LogWeb.lines.Add(' Enviando fotos dos complementos ...');
  FrmServidor.LogWeb.lines.Add('');

  while not FotosComplementos.Eof do
  begin
    tipo := 'G';

    FrmServidor.LogWeb.lines.Add(inttostr(FotosComplementos.recno) + '/' +
      inttostr(total) + ' Enviando ... complemento: ' +
      FotosComplementosCOM_ID.AsString + ' - ' +
      FotosComplementosCOM_DESCRICAO.AsString);

    try
      FotosComplementosCOM_IMAGEM.SaveToFile
        ('g' + FotosComplementosCOM_ID.AsString + '.jpg');

      Origem := PChar('g' + FotosComplementosCOM_ID.AsString + '.jpg');
      FrmServidor.FTP.Put(Origem);

      { FrmServidor.LogWeb.lines.Add('Grupo: ' + FotosGruposPGRU_ID.AsString +
        ' - ' + FotosGruposPGRU_DESCRICAO.AsString + 'enviado com sucesso.');
      }
      if fileexists(PChar('g' + FotosComplementosCOM_ID.AsString + '.jpg')) then
        deletefile(PChar('g' + FotosComplementosCOM_ID.AsString + '.jpg'));

      FotosComplementos.Next;
      Application.ProcessMessages;

    except
      FrmServidor.LogWeb.lines.Add(' Erro ao enviar complemento: ' +
        FotosGruposPGRU_ID.AsString + ' - ' +
        FotosGruposPGRU_DESCRICAO.AsString);

      FotosGrupos.Next;
      Application.ProcessMessages;

    end;

  end;

  FrmServidor.LogWeb.lines.Add('');
  FrmServidor.LogWeb.lines.Add('*******************************************');
  FrmServidor.LogWeb.lines.Add('Envio de dados concluído com sucesso.');
  FrmServidor.LogWeb.lines.Add('*******************************************');

end;

procedure TFrmServidor.BitBtn8Click(Sender: TObject);
var
  sResponse, sql, ESTOQUEPRODUTO, CAMPOESTOQUE: string;
  JSON: TStringlist;
  query: TFDQuery;
  total, paginas, paginaatual, resto: Integer;
begin
  FrmServidor.LogWeb.lines.clear;
  query := TFDQuery.create(Self);
  query.connection := Up;
  query.sql.Text :=
    'select count(*) as total from tb_produto WHERE PRD_EXPORTAR = ''S'' AND PRD_EMPRESA = '
    + empresa;
  query.open;
  total := query.FieldByName('total').AsInteger;
  query.Close;

  paginas := Trunc(total / 100);

  resto := total - (paginas * 100);

  paginaatual := 1;

  ESTOQUEPRODUTO := '';
  CAMPOESTOQUE := '';
  if ESTOQUE = 'CONTABIL' then
    CAMPOESTOQUE := ' , PE.prde_estoque_nf AS PRD_ESTOQUE_ATUAL '
  ELSE
    CAMPOESTOQUE := ' , PE.prde_estoque AS PRD_ESTOQUE_ATUAL ';

  for paginaatual := 1 to paginas do
  begin
    JSON := TStringlist.create;

    sql := ' SELECT first 100 skip ' + inttostr((paginaatual * 100) - 100) +
      ' EMP_CNPJ, PRD_EMPRESA, PRD_STATUS, PRD_ID, PRD_DESCRICAO, PRD_GRUPO, PRD_SUBGRUPO, PRD_UN_VENDA, PRD_PRECO_VENDA, REPLACE( PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') as PRD_OBSERVACAO '
      + CAMPOESTOQUE;
    sql := sql +
      ' FROM TB_PRODUTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PRD_EMPRESA LEFT JOIN tb_produto_estoque PE ON PE.prde_empresa = PRD_EMPRESA AND PE.prde_produto = PRD_ID and pe.prde_local = '
      + FrmServidor.LOCALESTOQUE;
    sql := sql + ' WHERE PRD_EXPORTAR = ''S'' AND PRD_EMPRESA =  ' + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add('Sem Produtos a enviar para o servidor...');
      exit;
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
        ' Enviando produtos para o servidor...');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postProdutos.php', 'json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
          ' Produtos enviados com sucesso.');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;

  JSON := TStringlist.create;

  sql := ' SELECT first ' + inttostr(resto) + ' skip ' + inttostr(paginas * 100)
    + ' EMP_CNPJ, PRD_EMPRESA, PRD_STATUS, PRD_ID, PRD_DESCRICAO, PRD_GRUPO, PRD_SUBGRUPO, PRD_UN_VENDA, PRD_PRECO_VENDA, REPLACE( PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') PRD_OBSERVACAO '
    + CAMPOESTOQUE;
  sql := sql +
    ' FROM TB_PRODUTO left join TB_EMPRESA on TB_EMPRESA.emp_id = PRD_EMPRESA LEFT JOIN tb_produto_estoque PE ON PE.prde_empresa = PRD_EMPRESA AND PE.prde_produto = PRD_ID and pe.prde_local =  '
    + FrmServidor.LOCALESTOQUE;

  sql := sql + ' WHERE PRD_EXPORTAR = ''S'' AND PRD_EMPRESA =  ' + empresa;

  // showmessage(sql);

  JSON.clear;
  JSON.Add(RetornaRegistros(sql));

  try
    HTTP1.Request.ContentType := 'application/json';
    HTTP1.Request.CharSet := 'utf-8';

    LogWeb.lines.Add(' Enviando restante dos produtos para o servidor...(' +
      inttostr(resto) + ')');

    try
      JSON.SaveToFile('json');
      sResponse := HTTP1.Post
        ('http://www.codigoup.com/delivery/api/postProdutos.php', 'json');
      deletefile('json');

      LogWeb.lines.Add(sResponse);
      LogWeb.lines.Add('Restante dos Produtos enviados com sucesso.(' +
        inttostr(resto) + ')');
    except
      on E: Exception do
        LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
    end;

  finally
    JSON.Free();
    HTTP1.Disconnect;
  end;

end;

procedure TFrmServidor.BitBtn9Click(Sender: TObject);
var
  sResponse, sql: string;
  JSON: TStringlist;
  query: TFDQuery;
  total, paginas, paginaatual, resto: Integer;
begin
  FrmServidor.LogWeb.lines.clear;
  query := TFDQuery.create(Self);
  query.connection := Up;
  query.sql.Text := 'select count(*) as total from tb_prod_grupo';
  query.open;
  total := query.FieldByName('total').AsInteger;
  query.Close;

  paginas := Trunc(total / 100);

  resto := total - (paginas * 100);

  paginaatual := 1;

  for paginaatual := 1 to paginas do
  begin
    JSON := TStringlist.create;
    sql := ' SELECT first 100 skip ' + inttostr((paginaatual * 100) - 100) +
      '  pgru_empresa, pgru_id, pgru_descricao, pgru_exibir_touch, pgru_ordem_touch, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_GRUPO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PGRU_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add('Sem grupos a enviar para o servidor...');
      exit;
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
        ' Enviando grupos para o servidor...');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postGrupos.php', 'Json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add(inttostr(paginaatual) + '/' + inttostr(paginas) +
          ' Grupos enviados com sucesso..');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;

  if resto > 0 then
  begin
    JSON := TStringlist.create;
    sql := ' SELECT first ' + inttostr(resto) + ' skip ' +
      inttostr(paginas * 100) +
      '  pgru_empresa, pgru_id, pgru_descricao, pgru_exibir_touch, pgru_ordem_touch, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_GRUPO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PGRU_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + empresa;

    JSON.clear;
    JSON.Add(RetornaRegistros(sql));
    if JSON.Text = '0' then
    begin
      LogWeb.lines.Add('Sem grupos a enviar para o servidor...');
    end;

    try
      HTTP1.Request.ContentType := 'application/json';
      HTTP1.Request.CharSet := 'utf-8';

      LogWeb.lines.Add('Enviando restante dos grupos para o servidor...(' +
        inttostr(resto) + ')');

      try
        JSON.SaveToFile('json');
        sResponse :=
          HTTP1.Post
          ('http://www.codigoup.com/delivery/api/postGrupos.php', 'Json');
        deletefile('json');

        LogWeb.lines.Add(sResponse);
        LogWeb.lines.Add('Restante de Grupos enviados com sucesso..(' +
          inttostr(resto) + ')');
      except
        on E: Exception do
          LogWeb.lines.Add('Erro no envio: '#13#10 + E.Message);
      end;

    finally
      JSON.Free();
      HTTP1.Disconnect;
    end;

  end;
end;

procedure TFrmServidor.ButtonStartClick(Sender: TObject);
VAR
  SERIAL, permite, uma: STRING;
  validade: TDate;

begin

  Up.Connected := false;
  Up.Params.clear;
  Up.Params.Add('CharacterSet=WIN1252');
  Up.Params.Add('Port=' + Edit4.Text);

  if Edit1.Text = '' then
    Up.Params.Database := edtDBUP.Text
  else
    Up.Params.Database := Edit1.Text + ':' + edtDBUP.Text;

  Up.Params.UserName := Edit5.Text;
  Up.Params.Password := Edit6.Text;
  Up.Params.DriverID := 'FB';
  Up.Connected := true;

  TB_EMPRESA.Close;
  TB_EMPRESA.sql.Text := 'select * from TB_EMPRESA WHERE EMP_ID = ' + empresa;
  TB_EMPRESA.open;

  NOMEEMPRESA := TB_EMPRESA.FieldByName('EMP_RAZAO_SOCIAL').AsString;
  CNPJEMPRESA := TB_EMPRESA.FieldByName('EMP_CNPJ').AsString;
  FrmServidor.Caption := 'Controle Web - Empresa: [' + NOMEEMPRESA + '-' +
    CNPJEMPRESA + ']';
  TB_EMPRESA.Close;

  { ESTRUTURA CHAVE CRIPTOGRAFADA
    10        20        30        40
    1234567890123456789012345678901234567890
    VSSNNNNNNNNNNDDMMAAAA0001T04871082000109

    1 = Status -> V - VALIDADE, A - ATIVADO, B - BLOQUEADO, I - INATIVO
    2 = Usa AppVenda -> S - Sim, N - Não
    3 = Usa AppGerencial (DashBoard) -> S - Sim, N - Não
    4 - 13 = Vazios para Futuras Configurações
    14 - 21 = Data de Validade
    22 - 25 = ID Revenda
    26 - Tipo Empresa -> C - Comercio, I - industria, A - Autonomo, M - MEI
    27 - FIM - CNPJ/CPF do Cliente
  }

  { TB_EMPRESA.CLOSE;
    TB_EMPRESA.SQL.Text := 'select * from TB_EMPRESA';
    TB_EMPRESA.OPEN;

    uma := 'N';

    TB_EMPRESA.First;
    while not TB_EMPRESA.Eof do
    begin
    SERIAL := TB_EMPRESA.FieldByName('EMP_SERIAL').AsString;
    SERIAL := DesCriptografa(SERIAL, 18);

    validade := StrToDate(Copy(SERIAL, 14, 2) + '/' + Copy(SERIAL, 16, 2) + '/'
    + Copy(SERIAL, 18, 4));

    permite := 'S';
    if (Copy(SERIAL, 1, 1) = 'B') then
    begin
    permite := 'N';
    end;

    if (Copy(SERIAL, 1, 1) = 'I') then
    begin
    permite := 'N';
    end;

    if (Copy(SERIAL, 1, 1) = 'A') or (Copy(SERIAL, 1, 1) = 'V') then
    if validade < now then
    begin
    permite := 'N';
    end;

    if (Copy(SERIAL, 2, 1) <> 'S') then
    begin
    permite := 'N';
    end;

    if (permite = 'S') then
    if uma = 'N' then
    uma := 'S';

    TB_EMPRESA.Next;

    end;

    if MacAddress <> 'D8-CB-8A-71-5C-FB' then
    begin
    if uma = 'N' then
    begin
    ShowMessage
    ('Licença inválida para Força de Vendas ! Procure sua revenda!');
    Application.Terminate;
    end;
    end;

    TB_EMPRESA.CLOSE;


    Up.Connected := false;
  }

  StartServer;
  ButtonStart.ENABLED := false;
  ButtonStop.ENABLED := true;

  TY.IconIndex := 0;

  FrmServidor.WindowState := wsMinimized;
  ShowWindow(Application.Handle, SW_HIDE);
  DUASOPCOES := 'N';
  BotDAO.QRY_PIZZA.open;
  BotDAO.QRY_PIZZA.First;
  while NOT BotDAO.QRY_PIZZA.Eof do
  BEGIN
    if BotDAO.qry_pizzaSTATUS.AsString = 'T' then
      DUASOPCOES := 'S';

    BotDAO.QRY_PIZZA.Next;
  END;

  if DESCRICAOGRUPO1 <> '' then
    FrmScravUP.Label1.Caption := DESCRICAOGRUPO1;

  if DESCRICAOGRUPO2 <> '' then
    FrmScravUP.Label2.Caption := DESCRICAOGRUPO2;

end;

procedure TFrmServidor.TerminateThreads;
begin
  if TDSSessionManager.Instance <> nil then
    TDSSessionManager.Instance.TerminateAllSessions;
end;

procedure TFrmServidor.CheckBox1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  Data: TInifile;
begin
  ShowMessage('O sistema será fechado para configuração do ScravUP.!');
  Data := TInifile.create(ExtractFilePath(Application.exename) +
    'CONFIGWEBSERVER.ini');

  if CheckBox1.Checked then
    Data.WriteString('CONFIGURACAO', 'ROBO', 'S')
  ELSE
    Data.WriteString('CONFIGURACAO', 'ROBO', 'N');
  Data.Free;

  BitBtn6.Click;
  BitBtn5.Click;

end;

procedure TFrmServidor.CheckBox2MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  Data: TInifile;
  Reg: TRegistry;
  S: string;
begin
  Data := TInifile.create(ExtractFilePath(Application.exename) +
    'CONFIGWEBSERVER.ini');

  if CheckBox2.Checked then
  begin
    try
      Reg := TRegistry.create(KEY_WRITE OR KEY_WOW64_64KEY);
      S := ExtractFileDir(Application.exename) + '\' +
        ExtractFileName(Application.exename);
      Reg.rootkey := HKEY_CURRENT_USER;
      Reg.Openkey('SOFTWARE\MICROSOFT\WINDOWS\CURRENTVERSION\RUN', false);
      Reg.WriteString(Application.exename, S);
      Reg.closekey;
      Reg.Free;

      Data.WriteString('CONFIGURACAO', 'INICIALIZAR', 'S');
      MessageDlg('Registro gravado com sucesso!', mtInformation, [mbOk], 0);

    except
      MessageDlg('Erro ao gravar registro!', mtInformation, [mbOk], 0);
    end;

  end
  else
  begin
    try
      Reg := TRegistry.create(KEY_WRITE OR KEY_WOW64_64KEY);
      S := ExtractFileDir(Application.exename) + '\' +
        ExtractFileName(Application.exename);
      Reg.rootkey := HKEY_CURRENT_USER;
      Reg.Openkey('SOFTWARE\MICROSOFT\WINDOWS\CURRENTVERSION\RUN', false);
      Reg.DeleteValue(Application.exename);
      Reg.closekey;
      Reg.Free;

      Data.WriteString('CONFIGURACAO', 'INICIALIZAR', 'N');
      MessageDlg('Registro apagado com sucesso!', mtInformation, [mbOk], 0);

    except
      MessageDlg('Erro ao apagar registro!', mtInformation, [mbOk], 0);
    end;
  end;

  Data.Free;

end;

procedure TFrmServidor.CheckBox3MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if CheckBox3.Checked then
  begin
    TmrBuscaPedido.ENABLED := true;
  end
  else
  begin
    TmrBuscaPedido.ENABLED := false;
  end;
end;

procedure TFrmServidor.CheckBox6Click(Sender: TObject);
begin

  if CheckBox6.Checked then
    Cobranca.ENABLED := true
  else
    Cobranca.ENABLED := false;

end;

procedure TFrmServidor.CobrancaTimer(Sender: TObject);
var
  hora_atual, msg, CELULAR, celular1, enviado: string;
begin

  if Panel1.Caption <> 'ONLINE' then
    exit;

  hora_atual := copy(TimeToStr(Now), 1, 5);

  if hora_atual = hora.Text then
  begin
    TB_RECEBIMENTO.sql.clear;

    TB_RECEBIMENTO.sql.Add(' select ');
    TB_RECEBIMENTO.sql.Add('   tb_recebimento.rec_dt_vencimento, ');
    TB_RECEBIMENTO.sql.Add('   tb_recebimento.rec_pessoa,  ');
    TB_RECEBIMENTO.sql.Add
      ('   cast(tb_recebimento.rec_observacao as varchar(100)) as rec_observacao, ');
    TB_RECEBIMENTO.sql.Add('   tb_pessoa.pes_rsocial_nome, ');
    TB_RECEBIMENTO.sql.Add('   tb_pessoa.pes_celular,  ');
    TB_RECEBIMENTO.sql.Add
      ('   iif((tb_recebimento.rec_tipo <> ''CR''), (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)), 0) as VALOR_ABERTO1, ');
    TB_RECEBIMENTO.sql.Add
      ('   (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as VALOR_ABERTO, ');
    TB_RECEBIMENTO.sql.Add('   tb_recebimento.rec_valor as VALOR_DOC ');

    TB_RECEBIMENTO.sql.Add(' from tb_recebimento     ');
    TB_RECEBIMENTO.sql.Add
      ('    left outer join tb_pessoa on (tb_recebimento.rec_pessoa = tb_pessoa.pes_id) ');
    TB_RECEBIMENTO.sql.Add
      ('    left outer join tb_especie_moeda on (tb_recebimento.rec_especie_moeda = tb_especie_moeda.esp_id) ');
    TB_RECEBIMENTO.sql.Add(' where ');
    TB_RECEBIMENTO.sql.Add('      (tb_recebimento.rec_empresa = ' +
      empresa + ' ) ');
    TB_RECEBIMENTO.sql.Add('       and   ');
    TB_RECEBIMENTO.sql.Add
      ('       (coalesce(tb_recebimento.rec_movimentar, '''') <> ''CX'') ');
    TB_RECEBIMENTO.sql.Add('       and ');
    TB_RECEBIMENTO.sql.Add
      ('       ( tb_recebimento.rec_status = ''AB'' or tb_recebimento.rec_status = ''PB'') ');

    TB_RECEBIMENTO.sql.Add('       and ');
    TB_RECEBIMENTO.sql.Add
      ('       (tb_pessoa.pes_celular is not null and tb_pessoa.pes_celular <> '''') ');

    TB_RECEBIMENTO.sql.Add('       and  ');
    TB_RECEBIMENTO.sql.Add
      ('       tb_recebimento.rec_dt_vencimento between current_date and current_date + '
      + dias.Text);
    TB_RECEBIMENTO.sql.Add(' order by    ');
    TB_RECEBIMENTO.sql.Add('       tb_recebimento.rec_pessoa ');

    TB_RECEBIMENTO.open;

    TB_RECEBIMENTO.First;

    while not TB_RECEBIMENTO.Eof do
    begin
      msg := '* ' + NOMEEMPRESA + '* \n';

      msg := msg + 'Olá , ' + TB_RECEBIMENTO.FieldByName('pes_rsocial_nome')
        .AsString + '! \n';
      msg := msg +
        'Constatamos em nossos sistemas um documento financeiro com vencimento em '
        + TB_RECEBIMENTO.FieldByName('rec_dt_vencimento').AsString;
      msg := msg + ' no valor de ' + formatfloat('R$ #.00',
        TB_RECEBIMENTO.FieldByName('VALOR_ABERTO').asfloat);
      msg := msg +
        ' caso já tenha quitado esse documento desconsidere essa mensagem. \n *Obrigado!* ';

      CELULAR := TB_RECEBIMENTO.FieldByName('PES_CELULAR').AsString;

      celular1 := CELULAR;

      FrmScravUP.Inject1.send(CELULAR, msg);

      enviado := 'Celular enviado: ' + CELULAR;

      if (length(CELULAR) = 10) and (copy(CELULAR, 3, 1) <> '9') then
      begin
        CELULAR := copy(CELULAR, 1, 2) + '9' + copy(CELULAR, 3, 8);

        if CELULAR <> celular1 then
          FrmScravUP.Inject1.send(CELULAR, msg);
        enviado := enviado + #13 + 'Celular enviado: ' + CELULAR;
      end;

      // FrmScravUP.gestor.OnInteracao := FrmScravUP.GestorInteracao;

      if copy(CELULAR, 3, 1) = '9' then
      begin
        CELULAR := copy(CELULAR, 1, 2) + copy(CELULAR, 4, 8);
        if CELULAR <> celular1 then
          FrmScravUP.Inject1.send(CELULAR, msg);

        enviado := enviado + #13 + 'Celular enviado: ' + CELULAR;
      end;

      FrmServidor.Log.lines.Add(msg + #13 + enviado);

      TB_RECEBIMENTO.Next;
    end;

    Cobranca.ENABLED := false;

  end;

end;

procedure TFrmServidor.FecharLoja1Click(Sender: TObject);
begin
  BitBtn16.Click;
end;

procedure TFrmServidor.FormClose(Sender: TObject; var Action: TCloseAction);
var
  Data: TInifile;
begin
  Action := caNone;
  Application.Minimize;
  ShowWindow(Application.Handle, SW_HIDE);
  tmrMin.ENABLED := true;

  Data := TInifile.create(ExtractFilePath(Application.exename) +
    'CONFIGWEBSERVER.ini');
  Data.WriteString('CONFIGURACAO', 'HOST', Edit1.Text);
  Data.WriteString('CONFIGURACAO', 'PORTA', Edit4.Text);
  Data.WriteString('CONFIGURACAO', 'BANCO', edtDBUP.Text);
  Data.WriteString('CONFIGURACAO', 'USUARIO', Edit5.Text);
  Data.WriteString('CONFIGURACAO', 'SENHA', Edit6.Text);
  Data.WriteString('CONFIGURACAO', 'PORTADATASNAP', EditPort.Text);
  if CheckBox2.Checked then
    Data.WriteString('CONFIGURACAO', 'INICIALIZAR', 'S')
  ELSE
    Data.WriteString('CONFIGURACAO', 'INICIALIZAR', 'N');

  if CheckBox1.Checked then
    Data.WriteString('CONFIGURACAO', 'ROBO', 'S')
  ELSE
    Data.WriteString('CONFIGURACAO', 'ROBO', 'N');

  if CheckBox3.Checked then
    Data.WriteString('CONFIGURACAO', 'BUSCAPEDIDO', 'S')
  ELSE
    Data.WriteString('CONFIGURACAO', 'BUSCAPEDIDO', 'N');

  Data.WriteString('CONFIGURACAO', 'MSGPRONTO', edtPronto.Text);
  Data.WriteString('CONFIGURACAO', 'MSGENTREGAR', edtEntregar.Text);
  Data.WriteString('CONFIGURACAO', 'MSGENTREGUE', edtEntregue.Text);
  Data.WriteString('CONFIGURACAO', 'MSGFINALIZADO', edtFinalizado.Text);

  Data.WriteString('CONFIGURACAO', 'DESCRICAOGRUPO1', edtGrupo1.Text);
  Data.WriteString('CONFIGURACAO', 'DESCRICAOGRUPO2', edtGrupo2.Text);

  Data.Free; // Libera a memória

end;

procedure TFrmServidor.FormCreate(Sender: TObject);
var
  Data: TInifile;
  sResponse, sStatus: String;
begin

  Pedido.CreateDataSet;

  FServer := TIdHTTPWebBrokerBridge.create(Self);

  Data := TInifile.create(ExtractFilePath(Application.exename) +
    'CONFIGWEBSERVER.ini');
  Edit1.Text := Data.ReadString('CONFIGURACAO', 'HOST', '');
  Edit4.Text := Data.ReadString('CONFIGURACAO', 'PORTA', '');
  edtDBUP.Text := Data.ReadString('CONFIGURACAO', 'BANCO', '');
  Edit5.Text := Data.ReadString('CONFIGURACAO', 'USUARIO', '');
  Edit6.Text := Data.ReadString('CONFIGURACAO', 'SENHA', '');
  EditPort.Text := Data.ReadString('CONFIGURACAO', 'PORTADATASNAP', '');
  AUTOSTART := Data.ReadString('CONFIGURACAO', 'AUTOSTART', '');
  ROBO := Data.ReadString('CONFIGURACAO', 'ROBO', '');
  ENABLED := Data.ReadString('CONFIGURACAO', 'ENABLED', '');
  CELULAR := Data.ReadString('CONFIGURACAO', 'CELULAR', '');

  LOCALESTOQUE := Data.ReadString('CONFIGURACAO', 'LOCALESTOQUE', '');
  if LOCALESTOQUE = '' then
    LOCALESTOQUE := '1';

  edt_local.Text := LOCALESTOQUE;

  dias.Text := Data.ReadString('CONFIGURACAO', 'DIAS', '');
  hora.Text := Data.ReadString('CONFIGURACAO', 'HORA', '');

  if CELULAR = '' THEN
    CELULAR := 'N';

  edt_relatorio.Text := Data.ReadString('CONFIGURACAO', 'RELATORIO', '');

  ESTOQUE := Data.ReadString('CONFIGURACAO', 'ESTOQUE', '');
  if ESTOQUE = '' THEN
    ESTOQUE := 'INVENTARIADO';

  if ESTOQUE = 'INVENTARIADO' then
    cbestoque.ItemIndex := 0;

  if ESTOQUE = 'CONTABIL' then
    cbestoque.ItemIndex := 1;

  if ESTOQUE = 'NENHUM' then
    cbestoque.ItemIndex := 2;

  empresa := Data.ReadString('CONFIGURACAO', 'EMPRESA', '');
  if empresa = '' then
    empresa := '1';

  MSGPRONTO := Data.ReadString('CONFIGURACAO', 'MSGPRONTO', '');
  edtPronto.Text := MSGPRONTO;

  MSGENTREGAR := Data.ReadString('CONFIGURACAO', 'MSGENTREGAR', '');
  edtEntregar.Text := MSGENTREGAR;

  MSGENTREGUE := Data.ReadString('CONFIGURACAO', 'MSGENTREGUE', '');
  edtEntregue.Text := MSGENTREGUE;

  MSGOBS := Data.ReadString('CONFIGURACAO', 'MSGOBS', '');
  edtObs.Text := MSGOBS;

  MSGFINALIZADO := Data.ReadString('CONFIGURACAO', 'MSGFINALIZADO', '');
  edtFinalizado.Text := MSGFINALIZADO;

  DESCRICAOGRUPO1 := Data.ReadString('CONFIGURACAO', 'DESCRICAOGRUPO1', '');
  edtGrupo1.Text := DESCRICAOGRUPO1;

  DESCRICAOGRUPO2 := Data.ReadString('CONFIGURACAO', 'DESCRICAOGRUPO2', '');
  edtGrupo2.Text := DESCRICAOGRUPO2;

  LINKWEB := Data.ReadString('CONFIGURACAO', 'LINKWEB', '');
  edtLink.Text := trim(LINKWEB);

  INATIVIDADE := Data.ReadString('CONFIGURACAO', 'INATIVIDADE', '');

  TIPOTELA := Data.ReadString('CONFIGURACAO', 'TIPOTELA', '');
  if TIPOTELA = '' then
    TIPOTELA := 'A';

  BLOQUEADO := Data.ReadString('CONFIGURACAO', 'BLOQUEADO', '');
  if BLOQUEADO = '' then
    BLOQUEADO := 'N';

  if (Data.ReadString('CONFIGURACAO', 'INICIALIZAR', '') = '') OR
    (Data.ReadString('CONFIGURACAO', 'INICIALIZAR', '') = 'N') then
    CheckBox2.Checked := false
  ELSE
    CheckBox2.Checked := true;

  if (Data.ReadString('CONFIGURACAO', 'BUSCAPRECO', '') = '') OR
    (Data.ReadString('CONFIGURACAO', 'BUSCAPRECO', '') = 'N') then
    CheckBox3.Checked := false
  ELSE
  begin
    CheckBox3.Checked := true;
    TmrBuscaPedido.ENABLED := true;
  end;

  if (Data.ReadString('CONFIGURACAO', 'BOASVINDAS', '') = '') OR
    (Data.ReadString('CONFIGURACAO', 'BOASVINDAS', '') = 'N') then
    CheckBox4.Checked := false
  ELSE
  begin
    CheckBox4.Checked := true;
  end;

  if (Data.ReadString('CONFIGURACAO', 'IMPRIMIRCHEGADA', '') = '') OR
    (Data.ReadString('CONFIGURACAO', 'IMPRIMIRCHEGADA', '') = 'N') then
    CheckBox5.Checked := false
  ELSE
  begin
    CheckBox5.Checked := true;
  end;

  if (Data.ReadString('CONFIGURACAO', 'COBRANCA', '') = '') OR
    (Data.ReadString('CONFIGURACAO', 'COBRANCA', '') = 'N') then
    CheckBox6.Checked := false
  ELSE
  begin
    CheckBox6.Checked := true;
    Cobranca.ENABLED := true;
  end;

  Data.Free;

  if ENABLED = '0' then
  begin
    EditPort.ENABLED := false;
    Edit1.ENABLED := false;
    Edit4.ENABLED := false;
    Edit5.ENABLED := false;
    Edit6.ENABLED := false;
    edtDBUP.ENABLED := false;
    CheckBox2.ENABLED := false;
  end;

  if (ROBO = 'S') or (trim(ROBO) = '') then
    CheckBox1.Checked := true;

  Up.Connected := false;
  Up.Params.clear;
  Up.Params.Add('CharacterSet=WIN1252');
  Up.Params.Add('Port=' + Edit4.Text);

  if Edit1.Text = '' then
    Up.Params.Database := edtDBUP.Text
  else
    Up.Params.Database := Edit1.Text + ':' + edtDBUP.Text;

  Up.Params.UserName := Edit5.Text;
  Up.Params.Password := Edit6.Text;
  Up.Params.DriverID := 'FB';
  Up.Connected := true;

  TB_EMPRESA.Close;
  TB_EMPRESA.sql.Text := 'select * from TB_EMPRESA WHERE EMP_ID = ' + empresa;
  TB_EMPRESA.open;

  NOMEEMPRESA := TB_EMPRESA.FieldByName('EMP_RAZAO_SOCIAL').AsString;
  CNPJEMPRESA := TB_EMPRESA.FieldByName('EMP_CNPJ').AsString;
  FrmServidor.Caption := 'Controle Web - Empresa: [' + NOMEEMPRESA + '-' +
    CNPJEMPRESA + ']';
  TB_EMPRESA.Close;

  HTTP1.Request.ContentType := 'application/json';
  HTTP1.Request.CharSet := 'utf-8';

  sResponse := HTTP1.Get
    ('http://codigoup.com/delivery/api/getEmpresaCnpj.php?empresa=' +
    CNPJEMPRESA);

  if length(trim(sResponse)) < 10 then
  begin
    TabSheet3.Visible := false;
    TabSheet4.Visible := false;
    // ShowMessage('Habilite sua loja virtual com a Código UP Sistemas !');
    // Application.Terminate;
  end
  else
  begin

    sStatus := HTTP1.Get
      ('http://codigoup.com/delivery/api/getEmpresaStatus.php?empresa=' +
      CNPJEMPRESA);

    if trim(sStatus) = 'A' then
    begin
      lblStatusLoja.Caption := 'Loja Aberta';
      lblStatusLoja.Font.Color := clgreen;
    end
    else
    begin
      lblStatusLoja.Caption := 'Loja Fechada';
      lblStatusLoja.Font.Color := clred;
    end;
  end;

end;

procedure TFrmServidor.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
    if fileexists('alerta.wav') then
      SndPlaySound('alerta.wav', SND_ASYNC);
end;

procedure TFrmServidor.FormResize(Sender: TObject);
begin

  if SOMEICONE = 'S' then
    tmrMin.ENABLED := true;

end;

procedure TFrmServidor.FormShow(Sender: TObject);
begin
  if AUTOSTART = '1' then
  begin
    tmrAbrir.ENABLED := true;
    ButtonStart.Click;
    FrmScravUP.Inject1.Config.AUTOSTART := true;
    FrmServidor.WindowState := wsMinimized;
    ShowWindow(Application.Handle, SW_HIDE);
    AUTOSTART := '999'
  end;

  if (ROBO = 'S') or (trim(ROBO) = '') then
  begin
    CheckBox1.Checked := true;
  end
  else
    CheckBox1.Checked := false;

end;

procedure TFrmServidor.SpeedButton1Click(Sender: TObject);
begin
  ODFB.InitialDir := ExtractFilePath(Application.exename);
  if ODFB.Execute() then
  begin
    edtDBUP.Text := ODFB.FileName;
  end;

end;

procedure TFrmServidor.StartServer;
begin
  if not FServer.Active then
  begin
    FServer.Bindings.clear;
    FServer.DefaultPort := strtoint(EditPort.Text);
    FServer.Active := true;
  end;
end;

procedure TFrmServidor.tmrAbrirTimer(Sender: TObject);
var
  I: Integer;
begin
  tmrAbrir.ENABLED := false;
  FrmScravUP.SpeedButton1.Click;
  for I := 0 to Screen.CustomFormCount - 1 do
  begin
    if Screen.CustomForms[I] <> Application.MainForm then
      Screen.CustomForms[I].Hide;
  end;

  Application.MainForm.Hide;

end;

procedure TFrmServidor.TmrBuscaPedidoTimer(Sender: TObject);
begin

  FrmServidor.btnBaixarPedidos.Click;
  FrmServidor.btnReceberPedidos.Click;

end;

procedure TFrmServidor.tmrMinTimer(Sender: TObject);
begin
  Application.MainForm.Hide;
  tmrMin.ENABLED := false;
end;

procedure TFrmServidor.TYMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  if Panel1.Caption = 'ONLINE' then
    if not ButtonStart.ENABLED then
      TY.Hint := 'DataSnap: ON / WhatsAPP: ON'
    else
      TY.Hint := 'DataSnap: OFF / WhatsAPP: ON.';

  if Panel1.Caption = 'OFFLINE' then
    if not ButtonStart.ENABLED then
      TY.Hint := 'DataSnap: ON / WhatsAPP: OFF'
    else
      TY.Hint := 'DataSnap: OFF / WhatsAPP: OFF.';

  if lblStatusLoja.Caption = 'Loja Aberta' then
    TY.Hint := TY.Hint + ' / Loja Virtual: ON';

  if (lblStatusLoja.Caption = 'Loja Fechada') then
    TY.Hint := TY.Hint + ' / Loja Virtual: OFF';

end;

function TFrmServidor.HexToString(H: String): String;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to length(H) div 2 do
    Result := Result + Char(strtoint('$' + copy(H, (I - 1) * 2 + 1, 2)));
end;

function TFrmServidor.DesCriptografa(texto: string; chave: Integer): String;
var
  cont: Integer;
  retorno: string;
begin
  texto := HexToString(texto);
  if (trim(texto) = EmptyStr) or (chave = 0) then
  begin
    Result := texto;
  end
  else
  begin
    retorno := '';
    for cont := 1 to length(texto) do
    begin
      retorno := retorno + chr(AsciiToInt(texto[cont]) - chave);
    end;
    Result := retorno;
  end;
end;

procedure TFrmServidor.edt_relatorioDblClick(Sender: TObject);
begin

  Frmrelatorios.Relatorios.open;
  Frmrelatorios.showmodal;
  edt_relatorio.Text := Frmrelatorios.RelatoriosCDARQUIVO.AsString;
  Frmrelatorios.Relatorios.Close;

end;

function TFrmServidor.AsciiToInt(Caracter: Char): Integer;
var
  I: Integer;
begin
  I := 32;
  while I < 255 do
  begin
    if chr(I) = Caracter then
      Break;
    I := I + 1;
  end;
  Result := I;
end;

function TFrmServidor.MacAddress: string;
var
  Lib: Cardinal;
  Func: function(GUID: PGUID): Longint; stdcall;
  GUID1, GUID2: TGUID;

begin
  Result := '';
  Lib := LoadLibrary('rpcrt4.dll');
  if Lib <> 0 then
  begin
    @Func := GetProcAddress(Lib, 'UuidCreateSequential');
    if Assigned(Func) then
    begin
      if (Func(@GUID1) = 0) and (Func(@GUID2) = 0) and
        (GUID1.D4[2] = GUID2.D4[2]) and (GUID1.D4[3] = GUID2.D4[3]) and
        (GUID1.D4[4] = GUID2.D4[4]) and (GUID1.D4[5] = GUID2.D4[5]) and
        (GUID1.D4[6] = GUID2.D4[6]) and (GUID1.D4[7] = GUID2.D4[7]) then
      begin
        Result := IntToHex(GUID1.D4[2], 2) + '-' + IntToHex(GUID1.D4[3], 2) +
          '-' + IntToHex(GUID1.D4[4], 2) + '-' + IntToHex(GUID1.D4[5], 2) + '-'
          + IntToHex(GUID1.D4[6], 2) + '-' + IntToHex(GUID1.D4[7], 2);
      end;
    end;
  end;
end;

procedure TFrmServidor.AbrirLoja1Click(Sender: TObject);
begin
  BitBtn15.Click;
end;

procedure TFrmServidor.AbrirScravUP1Click(Sender: TObject);
begin
  Application.MainForm.Show;
  Application.MainForm.WindowState := wsNormal;
  SOMEICONE := 'N';
end;

procedure TFrmServidor.AbrirWhatsAPPWEB1Click(Sender: TObject);
begin
  if not FrmScravUP.Inject1.FormQrCodeShowing then
    FrmScravUP.Inject1.FormQrCodeShowing := true;
end;

procedure TFrmServidor.ApagaRegistro(Raiz: string; chave, Valor: string);
var
  Registro: TRegistry;
begin
  Registro := TRegistry.create(KEY_WRITE);
  // Chama o construtor do objeto
  Registro.Openkey(Raiz + chave, true); // Cria a chave
  Registro.DeleteValue(Valor);
  // Grava o endereço da sua aplicação no Registro
  Registro.closekey; // Fecha a chave e o objeto
  Registro.Free;
end;

function TFrmServidor.WinVersion: string;
var
  VersionInfo: TOSVersionInfo;
begin
  VersionInfo.dwOSVersionInfoSize := SizeOf(VersionInfo);
  GetVersionEx(VersionInfo);
  Result := '';
  with VersionInfo do
  begin
    case dwPlatformId of
      1:
        case dwMinorVersion of
          0:
            Result := 'w95';
          10:
            Result := 'w98';
          90:
            Result := 'wMe';
        end;
      2:
        case dwMajorVersion of
          5:
            case dwMinorVersion of
              0:
                Result := 'w2000';
              1:
                Result := 'wXP';
              2:
                Result := 'ws2003';
            end;
          6:
            case dwMinorVersion of
              0:
                Result := 'wVista';
              1:
                Result := 'w7';
              2:
                Result := 'w8';
              3:
                Result := 'w8.1';
            end;
          10:
            Result := 'w10';

        end;
    end;
  end;
  if (Result = '') then
    Result := '0';
end;

function TFrmServidor.EnviaProdutos(empresa: Integer): String;
begin

end;

function TFrmServidor.FTPDirExists(DirName: String; IdFTPComp: TIdFTP): Boolean;
Var
  DirList: TStringlist;
begin
  Result := false;
  DirList := TStringlist.create;
  IdFTPComp.List(DirList, DirName, true);
  if DirList.Count > 0 then
    Result := true;
  DirList.Free;
end;

function TFrmServidor.RetornaRegistros(query: String): String;
var
  FDQuery: TFDQuery;
  field_name, nomeDaColuna, valorDaColuna: String;
  I: Integer;
begin
  FDQuery := TFDQuery.create(nil);
  try
    FDQuery.connection := Up;
    FDQuery.sql.Text := query;
    FDQuery.Active := true;
    FDQuery.First;
    if FDQuery.RecordCount <= 0 then
    begin
      Result := '0';
      exit;
    end;

    Result := '[';
    while (not FDQuery.Eof) do
    begin
      Result := Result + '{';
      for I := 0 to FDQuery.FieldDefs.Count - 1 do
      begin
        nomeDaColuna := FDQuery.FieldDefs[I].Name;
        valorDaColuna := FDQuery.FieldByName(nomeDaColuna).AsString;
        Result := Result + '"' + nomeDaColuna + '":"' + TrocaCaracterEspecial
          (valorDaColuna, true) + '",';
      end;
      Delete(Result, length(Result), 1);
      Result := Result + '},';

      FDQuery.Next;
    end;
    FDQuery.Refresh;

    Delete(Result, length(Result), 1);
    Result := Result + ']';

  finally
    FDQuery.Free;
  end;
end;

function TFrmServidor.TrocaCaracterEspecial(aTexto: string;
  aLimExt: Boolean): string;
const
  // Lista de caracteres especiais
  xCarEsp: array [1 .. 40] of String = ('á', 'à', 'ã', 'â', 'ä', 'Á', 'À', 'Ã',
    'Â', 'Ä', 'é', 'è', 'É', 'È', 'í', 'ì', 'Í', 'Ì', 'ó', 'ò', 'ö', 'õ', 'ô',
    'Ó', 'Ò', 'Ö', 'Õ', 'Ô', 'ú', 'ù', 'ü', 'Ú', 'Ù', 'Ü', 'ç', 'Ç', 'ñ', 'Ñ',
    'ê', 'Ê');
  // Lista de caracteres para troca
  xCarTro: array [1 .. 40] of String = ('a', 'a', 'a', 'a', 'a', 'A', 'A', 'A',
    'A', 'A', 'e', 'e', 'E', 'E', 'i', 'i', 'I', 'I', 'o', 'o', 'o', 'o', 'o',
    'O', 'O', 'O', 'O', 'O', 'u', 'u', 'u', 'u', 'u', 'u', 'c', 'C', 'n', 'N',
    'e', 'E');
  // Lista de Caracteres Extras
  xCarExt: array [1 .. 50] of string = ('<', '>', '!', '@', '#', '$', '%', '¨',
    '&', '*', '(', ')', '_', '+', '=', '{', '}', '[', ']', '?', ';', ':', '^',
    '*', '"', '~', '^', '´', '`', '¨', 'æ', 'Æ', 'ø', '£', 'Ø', 'ƒ', 'ª', 'º',
    '¿', '®', '½', '¼', 'ß', 'µ', 'þ', 'ý', 'Ý', '/', '\', '''');
var
  xTexto: string;
  I: Integer;
begin
  xTexto := aTexto;
  for I := 1 to 40 do
    xTexto := StringReplace(xTexto, xCarEsp[I], xCarTro[I], [rfreplaceall]);
  // De acordo com o parâmetro aLimExt, elimina caracteres extras.
  if (aLimExt) then
    for I := 1 to 50 do
      xTexto := StringReplace(xTexto, xCarExt[I], '', [rfreplaceall]);
  Result := xTexto;
end;

procedure TFrmServidor.JsonToDataset(aDataset: TDataSet; aJSON: string);
var
  JObj: TJSONArray;
  vConv: TCustomJSONDataSetAdapter;
begin
  if (aJSON = EmptyStr) then
  begin
    exit;
  end;
  JObj := TJSONObject.ParseJSONValue(aJSON) as TJSONArray;
  vConv := TCustomJSONDataSetAdapter.create(Nil);
  try
    vConv.DataSet := aDataset;
    vConv.UpdateDataSet(JObj);
  finally
    vConv.Free;
    JObj.Free;
  end;
end;

end.
