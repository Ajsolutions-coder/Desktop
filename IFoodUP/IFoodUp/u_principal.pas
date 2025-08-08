unit u_principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.Buttons,

  // units adicionais obrigatórias -->
  uTInject.ConfigCEF, uTInject, uBotGestor, uBotConversa, uBotDAO,
  uTInject.Constant, uTInject.JS,
  uTInject.Console, uTInject.Diversos, uTInject.AdjustNumber, uTInject.Config,
  uTInject.Classes,
  // <--

  System.StrUtils, DateUtils, Vcl.ExtDlgs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.Menus, REST.Types, REST.Response.Adapter, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope, Vcl.Imaging.jpeg, IPPeerClient,
  Vcl.DBCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TFrmScravUP = class(TForm)
    Inject1: TInject;
    OpenPictureDialog1: TOpenPictureDialog;
    Label1: TLabel;
    Label2: TLabel;
    DBGrid1: TDBGrid;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Sai1: TMenuItem;
    DBGrid2: TDBGrid;
    Timer1: TTimer;
    Label3: TLabel;
    Memo1: TMemo;
    RESTClient1: TRESTClient;
    RESTResponse1: TRESTResponse;
    RESTRequest1: TRESTRequest;
    RESTResponseDataSetAdapter1: TRESTResponseDataSetAdapter;
    lblStatus: TLabel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Bloqueados1: TMenuItem;
    Pedidoswhatsapp1: TMenuItem;
    SpeedButton4: TSpeedButton;
    DsGrupos: TDataSource;
    cxLookupComboBox1: TcxLookupComboBox;
    cxLookupComboBox2: TcxLookupComboBox;
    Image1: TImage;
    SpeedButton3: TSpeedButton;
    procedure Inject1GetUnReadMessages(const Chats: TChatList);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Sai1Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure Inject1Connected(Sender: TObject);
    procedure Bloqueados1Click(Sender: TObject);
    procedure Pedidoswhatsapp1Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure Inject1GetStatus(Sender: TObject);
  private
    { Private declarations }

    // Curso

    procedure EnviarMenu_ObservacoesItemPizza(AItem: string);

  public
    gestor: TBotManager;
    conversaAtual: TBotConversa;
    function GetStrNumber(const S: string): string;
    { Public declarations }
    // Curso --->
    procedure GestorInteracao(conversa: TBotConversa);
    procedure EnviarMenu_Principal(AData: TDate; AIDCliente: string);
    procedure EnviarMenu_PrincipalADM;
    procedure EnviarMensagem_listaNegra;
    procedure EnviarMensagem(AEtapa: integer; ATexto: String;
      AAnexo: String = ''; ATipo: integer = 0);
    procedure EnviarAvisoInativo(AIDPedido: integer);
    function TextoOpcoesSeteDias: string;
    procedure Enviar_cardapio;
    procedure Enviar_endereco;
    procedure EnviarMenu_pizza(ATipo: string);
    procedure EnviarMenu_bebidas(ATipo: string);
    procedure EnviarMenu_PrincipalPedidoDUO(AItem: integer; AIDPedido: integer;
      ATipoItem: string = ''; ADoisSabores: string = ''; ObsItem: String = '');
    procedure EnviarMenu_PrincipalPedido(AItem: integer; AIDPedido: integer;
      ATipoItem: string = ''; ADoisSabores: string = ''; AObsItem: String = '');
    procedure EnviarAvisoOpcaoInvalida;
    procedure Enviar_revisaoPedido(AIDPedidoRev: integer; AData: TDate;
      AIDCliente: string);
    procedure Enviar_finalizarPedido(AIDPedido: integer; AData: TDate;
      AIDCliente: string);
    procedure EnviarMenu_removerItem(AIDPedidoRemove: integer; AData: TDate;
      AIDCliente: string);
    procedure EnviarMenu_confirmaExclusaoItem(AIDItem: string);
    procedure enviarEnderecoEntrega;
    procedure EnviarMenu_solicitaLocalizacao;
    procedure EnviarMenu_formaPagamento(AIDPedido: integer;
      AEndereco: string = '');
    procedure EnviarMenu_Observacoes(AFormaPgt: string = '');
    procedure EnviarMenu_etapaFinal(AObservacoes: string);
    procedure EnviarMenu_localizacao(vLat, vLng: string);
    procedure EnviarMenu_solicitarEndereco;
    procedure EnviarMenu_processaEndereco(AEndereco: string);
    procedure EnviarMenu_confirmaEndereco(AIDPedido: integer);
    procedure EnviarMenu_primeiroSabor;
    procedure EnviarMenu_segundoSabor(AItem: integer; AIDPedido: integer;
      ATipoItem: string = ''; ADoisSabores: string = '');
    procedure EnviarMenu_ObservacoesItem(AItem: string);
    // <-- curso

  end;

var
  FrmScravUP: TFrmScravUP;

const
  MENSAGEM_VOLTAR_INICIO = '\n\nPara retornar ao menu inicial digite *Início*';

const
  MENSAGEM_TEMPO_PEDIDO =
    '\n*Importante*: Você tem um tempo de %s 5 minutos para finalizar seu pedido,'
    + 'caso contrário, ele será *cancelado* automaticamente.';

implementation

uses
  System.TypInfo, System.NetEncoding, System.JSON, uBlackList, uPedidos,
  FrmPrincipalDS, u_principalSMS;

{$R *.dfm}

procedure TFrmScravUP.EnviarMensagem(AEtapa: integer; ATexto: String;
  AAnexo: String = ''; ATipo: integer = 0);
begin
  conversaAtual.Etapa := AEtapa;
  conversaAtual.Pergunta := ATexto;
  conversaAtual.Resposta := '';

  if AAnexo <> '' then
  begin
    if ATipo = 0 then
    begin
      Inject1.SendBase64('data:image/jpg;base64,' + AAnexo, conversaAtual.id,
        'file', conversaAtual.Pergunta);
    end
    else
    begin
      Inject1.SendFile(conversaAtual.id, AAnexo, conversaAtual.Pergunta);
    end;
  end
  else if ATexto <> '' then
  begin
    Inject1.send(conversaAtual.id, conversaAtual.Pergunta);
  end;
end;

procedure TFrmScravUP.EnviarMensagem_listaNegra;
var
  AText: String;
begin
  BotDao.qry_empresa.Open;

  AText := AText + Inject1.Emoticons.AtendenteM + Inject1.Emoticons.Erro +
    'Olá *' + conversaAtual.Nome + '*! \n';

  AText := AText + 'Você está no Atendimento Automático *' +
    BotDao.qry_empresaEMP_FANTASIA.AsString + '*\n';

  AText := AText + Inject1.Emoticons.Atencao +
    'Não é possível continuar. Seu número encontra-se bloqueado.\n\n';
  AText := AText + Inject1.Emoticons.Atencao +
    'Entre em contato com a nossa *central do cliente* e solicite o desbloqueio. Ligue: '
    + BotDao.qry_empresaEMP_TELEFONE.AsString + '\n\n';
  EnviarMensagem(0, AText);
  BotDao.qry_empresa.close;
end;

procedure TFrmScravUP.Enviar_cardapio;
var
  AText: String;
  ABase64: TStringList;
  LInput, LOutput: TMemoryStream;
begin
  try
    ABase64 := TStringList.Create;
    LOutput := TMemoryStream.Create;

{$IFDEF VER330}
    Image1.Picture.loadFromStream(BotDao.MostrarCardapio);
{$ENDIF}
{$IFDEF VER320}
    Image1.Picture.loadFromStream(BotDao.MostrarCardapio);
{$ENDIF}
{$IFDEF VER310}
    Image1.Picture.Bitmap.loadFromStream(BotDao.MostrarCardapio);
{$ENDIF}
{$IFDEF VER300}
    Image1.Picture.Bitmap.loadFromStream(BotDao.MostrarCardapio);
{$ENDIF}
    TNetEncoding.Base64.Encode(BotDao.MostrarCardapio, LOutput);
    LOutput.Position := 0;
    ABase64.loadFromStream(LOutput);
    AText := '';
    AText := AText + Inject1.Emoticons.AtendenteM +
      'Confira nossa tabela de preços!\n\n';

    AText := AText + 'Por favor *DIGITE* um número como opção:  \n\n';

    // opcoes
    BotDao.qry_empresa.close;
    BotDao.qry_empresa.Open;
    if (BotDao.qry_empresaEMP_RAZAO_SOCIAL.AsString = 'ZE PILEQUE') then
    begin
      AText := AText + Inject1.Emoticons.Um + ' ' + Label1.Caption + '\n';
      AText := AText + Inject1.Emoticons.Dois + ' ' + Label2.Caption + '\n';
    end
    else
    begin

      AText := AText + Inject1.Emoticons.Dois + ' ' + Label1.Caption + '\n';
      AText := AText + Inject1.Emoticons.tres + ' ' + Label2.Caption + '\n';

    end;

    AText := AText + Inject1.Emoticons.seis + ' Revisar meu pedido \n';
    AText := AText + Inject1.Emoticons.sete +
      ' Quero finaliza meu pedido, tudo certo!';

    EnviarMensagem(1, AText, ABase64.Text);
  finally
    LOutput.Free;
    ABase64.Free;
  end;
end;

procedure TFrmScravUP.Enviar_endereco;
var
  AText: TStringList;
begin
  try
    AText := TStringList.Create;

    AText.Text := '';
    AText.Add(Inject1.Emoticons.AtendenteM + 'Confira nosso endereço!\n\n');
    AText.Add('');
    BotDao.qry_empresa.close;
    BotDao.qry_empresa.Open;
    AText.Add('*' + BotDao.qry_empresaEMP_FANTASIA.AsString + '*\n\n');
    AText.Add('');
    AText.Add(BotDao.qry_empresaEMP_ENDERECO.AsString + ', ' +
      BotDao.qry_empresaEMP_NUMERO.AsString);
    AText.Add(BotDao.qry_empresaEMP_BAIRRO.AsString);
    AText.Add(BotDao.qry_empresaCID_NOME.AsString + '/' +
      BotDao.qry_empresaEST_SIGLA.AsString);
    AText.Add(BotDao.qry_empresaEMP_TELEFONE.AsString);
    AText.Add(BotDao.qry_empresaEMP_CELULAR.AsString);
    BotDao.qry_empresa.close;
    EnviarMensagem(1, AText.Text, '');
  finally
  end;
end;

procedure TFrmScravUP.Enviar_finalizarPedido(AIDPedido: integer; AData: TDate;
  AIDCliente: string);
var
  AText: String;
begin
  AText := AText + Inject1.Emoticons.AtendenteM +
    ' Finalizar pedido. Seus itens: \n\n';
  AText := AText + BotDao.revisarPedido(AIDPedido, AData, AIDCliente);
  AText := AText + '\n\n' + Inject1.Emoticons.SetaDireita +
    'Para finalizar o pedido digite *FIM*';
  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;

  BotDao.qrydados.close;
  BotDao.qrydados.SQL.Text :=
    'select * from TBL_ITEMPEDIDO where ITEMPEDIDO_PEDIDO_ID = ' +
    inttostr(AIDPedido);
  BotDao.qrydados.Open;

  if BotDao.qrydados.RecordCount > 0 then
  begin
    EnviarMensagem(6, format(AText, [Inject1.Emoticons.Relogio]));
  end
  else
  begin
    // opcoes
    AText := '';
    AText := AText + Inject1.Emoticons.LoiraTriste + Inject1.Emoticons.Erro +
      'Ops.. Não encontrei *item no pedido* para você. Inclua um *item*! É bem rapidinho eim..Vamos lá?\nDigite um *número* como opção:\n\n';

    BotDao.qry_empresa.close;
    BotDao.qry_empresa.Open;
    if (BotDao.qry_empresaEMP_RAZAO_SOCIAL.AsString = 'ZE PILEQUE') then
    begin
      AText := AText + Inject1.Emoticons.Um + ' ' + Label1.Caption + '\n';
      AText := AText + Inject1.Emoticons.Dois + ' ' + Label2.Caption + '\n';
    end
    else
    begin

      if (BotDao.qry_empresaEMP_CNPJ.AsString = '26537298000167') then
        AText := AText + Inject1.Emoticons.Um + ' Tabela de Preços \n'
      else
        AText := AText + Inject1.Emoticons.Um + ' Tabela de Preços \n';

      AText := AText + Inject1.Emoticons.Dois + ' ' + Label1.Caption + '\n';
      AText := AText + Inject1.Emoticons.tres + ' ' + Label2.Caption + '\n';
    end;

    AText := AText + Inject1.Emoticons.seis + ' Revisar meu pedido \n';
    AText := AText + Inject1.Emoticons.sete +
      ' Quero finalizar meu pedido, tudo certo! \n';
    // AText := AText + MENSAGEM_TEMPO_PEDIDO;
    EnviarMensagem(1, format(AText, [Inject1.Emoticons.Relogio]));
  end;

  BotDao.qrydados.close;
end;

procedure TFrmScravUP.EnviarMenu_Observacoes(AFormaPgt: string);
var
  AText: String;
begin
  // gravando a forma de pagamento
  conversaAtual.formaPGT := AFormaPgt;

  AText := AText + Inject1.Emoticons.AtendenteM +
    'Estamos quase no final ok? \n\n';
  AText := AText + Inject1.Emoticons.LapisEPapel +
    'Digite alguma *observação* no pedido, por exemplo: *Se precisa de troco*, etc... \nOu então digite um *OK* para continuar.';
  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(11, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.EnviarMenu_ObservacoesItem(AItem: string);
var
  AText, tipo: String;
begin
  conversaAtual.IDItem := StrToint(AItem);

  BotDao.qrydados.close;
  BotDao.qrydados.SQL.Text := 'select * ';
  BotDao.qrydados.SQL.Add
    ('  from TB_PROD_COMPLEMENTO inner join tb_complemento on tb_complemento.com_id ');
  BotDao.qrydados.SQL.Add
    ('   = TB_PROD_COMPLEMENTO.pco_complemento inner join tb_produto on             ');
  BotDao.qrydados.SQL.Add
    ('    tb_produto.prd_id = TB_PROD_COMPLEMENTO.pco_produto                      ');
  BotDao.qrydados.SQL.Add
    ('    where tb_complemento.COM_STATUS = ''A'' and tb_produto.prd_id = (select first 1 p.pizza_id from tbl_pizza p where p.STATUS <> ''I'' AND p.pizza_id_menu =     ');
  BotDao.qrydados.SQL.Add
    (AItem + ') order by COM_TIPO, tb_complemento.com_id ');
  BotDao.qrydados.Open;

  if not BotDao.qrydados.IsEmpty then
  begin
    if BotDao.qrydados.FieldByName('PRD_OBSERVACAO').AsString <> '' then
    begin
      AText := AText + Inject1.Emoticons.AtendenteM;
      if trim(BotDao.qrydados.FieldByName('PRD_OBSERVACAO').AsString) <> '' then
        AText := AText + Inject1.Emoticons.LapisEPapel + ' ' +
          BotDao.qrydados.FieldByName('PRD_OBSERVACAO').AsString;
    end
    else
    begin
      AText := AText + Inject1.Emoticons.AtendenteM;
      AText := AText + Inject1.Emoticons.LapisEPapel +
        ' DIGITE somente o(s) CÓDIGO(s) dos Complementos abaixo que desejar ou digite *0* se não desejar incluir.';
      AText := AText +
        '\n Se desejar mais de um digite SEPARADO POR VÍRGULAS \n *Ex: 1,2,3* \n\n';
    end;
    tipo := '0';

    if BotDao.qrydados.FieldByName('COM_TIPO').AsString = 'A' then
    begin

      while not BotDao.qrydados.eof do
      begin

        if (tipo = '0') and (BotDao.qrydados.FieldByName('COM_TIPO')
          .AsString = 'A') then
        begin
          AText := AText + '\n *ACRÉSCIMOS* \n\n';
          tipo := 'A'
        end;

        if (tipo = '0') and (BotDao.qrydados.FieldByName('COM_TIPO')
          .AsString = 'R') then
        begin
          AText := AText + '\n *RETIRADAS* \n\n';
          tipo := 'R'
        end;

        if (tipo = 'A') and (BotDao.qrydados.FieldByName('COM_TIPO')
          .AsString = 'R') then
        begin
          AText := AText + '\n *RETIRADAS* \n\n';
          tipo := 'R'
        end;

        AText := AText + Inject1.Emoticons.SetaDireita + ' *' +
          BotDao.qrydados.FieldByName('COM_ID').AsString + '* - ' +
          BotDao.qrydados.FieldByName('COM_DESCRICAO').AsString + ' *' +
          formatFloat('R$ 0.00', BotDao.qrydados.FieldByName('COM_VALOR')
          .value) + '* \n';

        BotDao.qrydados.next;

      end;
    end;

    AText := AText + MENSAGEM_VOLTAR_INICIO;
    EnviarMensagem(21, format(AText, [Inject1.Emoticons.Relogio]));
  end
  else
  begin
    // obseracao
    BotDao.qrydados.close;
    BotDao.qrydados.SQL.Text :=
      'select * from TB_PRODUTO where PRD_ID = (select first 1 p.pizza_id from tbl_pizza p where p.STATUS <> ''I'' AND p.pizza_id_menu = '
      + AItem + ')';
    BotDao.qrydados.Open;

    AText := AText + Inject1.Emoticons.AtendenteM;

    BotDao.qry_empresa.close;
    BotDao.qry_empresa.Open;

    if (BotDao.qry_empresaEMP_CNPJ.AsString = '26537298000167') then
    begin
      if trim(BotDao.qrydados.FieldByName('PRD_OBSERVACAO').AsString) <> '' then
        AText := AText + Inject1.Emoticons.LapisEPapel + ' ' +
          BotDao.qrydados.FieldByName('PRD_OBSERVACAO').AsString
      else
        AText := AText + Inject1.Emoticons.LapisEPapel +
          'Digite alguma *observação* para o item : ' +
          BotDao.qrydados.FieldByName('PRD_DESCRICAO').AsString +
          '\n Ou então digite um *OK* para continuar.';
    end
    else
    begin

      if trim(BotDao.qrydados.FieldByName('PRD_OBSERVACAO').AsString) <> '' then
        AText := AText + Inject1.Emoticons.LapisEPapel + ' ' +
          BotDao.qrydados.FieldByName('PRD_OBSERVACAO').AsString
      else
        AText := AText + Inject1.Emoticons.LapisEPapel +
          'Digite alguma *observação* no item, por exemplo: *Sem cebola*, *sem batatas*, etc... \nOu então digite um *OK* para continuar.';

    end;
    if trim(BotDao.qrydados.FieldByName('PRD_ID').AsString) = '' then
    begin
      AText := Inject1.Emoticons.LoiraTriste + Inject1.Emoticons.duvida +
        ' Desculpe, sua resposta *não é válida*. Escolha um item da lista abaixo:\n\n';
      AText := AText + BotDao.ListaMenuPizza;

      AText := AText + MENSAGEM_VOLTAR_INICIO;
      EnviarMensagem(conversaAtual.Etapa,
        format(AText, [Inject1.Emoticons.Relogio]));
    end
    else
      EnviarMensagem(21, format(AText, [Inject1.Emoticons.Relogio]));

  end;

  BotDao.qrydados.close;
end;

procedure TFrmScravUP.EnviarMenu_ObservacoesItemPizza(AItem: string);
var
  AText: String;
begin
  conversaAtual.IDItem := StrToint(AItem);
  AText := AText + Inject1.Emoticons.AtendenteM;
  AText := AText + Inject1.Emoticons.LapisEPapel +
    'Digite alguma *observação* no item, por exemplo: *Sem cebola*, *sem batatas*, etc... \nOu então digite um *OK* para continuar.';
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(22, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.Enviar_revisaoPedido(AIDPedidoRev: integer; AData: TDate;
  AIDCliente: string);
var
  AText: String;
begin
  AText := AText + Inject1.Emoticons.AtendenteM + ' Revise seu pedido: \n\n';
  AText := AText + BotDao.revisarPedido(AIDPedidoRev, AData, AIDCliente);
  AText := AText + '\n\n' + Inject1.Emoticons.SetaDireita +
    'Para remover um item digite *REMOVER*';
  AText := AText + '\n\n' + Inject1.Emoticons.SetaDireita +
    'Para finalizar o pedido digite *FIM*';
  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;

  BotDao.qrydados.close;
  BotDao.qrydados.SQL.Text :=
    'select * from TBL_ITEMPEDIDO where ITEMPEDIDO_PEDIDO_ID = ' +
    inttostr(AIDPedidoRev);
  BotDao.qrydados.Open;

  if BotDao.qrydados.RecordCount > 0 then
  begin
    EnviarMensagem(3, format(AText, [Inject1.Emoticons.Relogio]));
  end
  else
  begin
    // opcoes
    AText := '';
    AText := AText + Inject1.Emoticons.LoiraTriste + Inject1.Emoticons.Erro +
      'Ops.. Não encontrei *itens no seu pedido*. Inclua pelo menos um *item*. É bem rapidinho eim..Vamos lá?\nDigite um *número* como opção:\n\n';

    BotDao.qry_empresa.close;
    BotDao.qry_empresa.Open;
    if (BotDao.qry_empresaEMP_RAZAO_SOCIAL.AsString = 'ZE PILEQUE') then
    begin
      AText := AText + Inject1.Emoticons.Um + ' ' + Label1.Caption + '\n';
      AText := AText + Inject1.Emoticons.Dois + ' ' + Label2.Caption + '\n';
    end
    else
    begin

      if (BotDao.qry_empresaEMP_CNPJ.AsString = '26537298000167') then
        AText := AText + Inject1.Emoticons.Um + ' Tabela de Preços \n'
      else
        AText := AText + Inject1.Emoticons.Um + ' Cardápio \n';

      AText := AText + Inject1.Emoticons.Dois + ' ' + Label1.Caption + '\n';
      AText := AText + Inject1.Emoticons.tres + ' ' + Label2.Caption + '\n';
    end;

    AText := AText + Inject1.Emoticons.seis + ' Revisar meu pedido \n';
    AText := AText + Inject1.Emoticons.sete +
      ' Quero finalizar meu pedido, tudo certo!';
    // AText := AText + MENSAGEM_TEMPO_PEDIDO;
    EnviarMensagem(1, format(AText, [Inject1.Emoticons.Relogio]));
  end;
end;

procedure TFrmScravUP.EnviarMenu_PrincipalPedido(AItem, AIDPedido: integer;
  ATipoItem, ADoisSabores: string; AObsItem: String);
var
  AText: String;
begin
  conversaAtual.IDInc := (conversaAtual.IDInc) + 1;
  conversaAtual.MaiorValor := 0;

  // Zero o MaiorValor para não confundir os pedidos DUO

  BotDao.qrydados.close;
  BotDao.qrydados.SQL.Text :=
    'select * from TB_PRODUTO where PRD_ID = (select first 1 p.bebida_id from tbl_bebida p where p.bebida_id_menu = '
    + inttostr(AItem) + ')';
  BotDao.qrydados.Open;

  if (ATipoItem = 'Bebida') and
    (BotDao.qrydados.FieldByName('PRD_ID').AsString = '') then
  begin
    AText := Inject1.Emoticons.LoiraTriste + Inject1.Emoticons.duvida +
      ' Desculpe, sua resposta *não é válida*. Escolha um item da lista abaixo:\n\n';
    AText := AText + BotDao.ListaMenuBebida;
    EnviarMensagem(conversaAtual.Etapa,
      format(AText, [Inject1.Emoticons.Relogio]));
  end
  else
  begin
    if (ATipoItem = 'Bebida') then
      conversaAtual.MaiorValor := BotDao.verificaValorBebida(ATipoItem, AItem,
        conversaAtual.MaiorValor)
    else
      conversaAtual.MaiorValor := BotDao.verificaValorPizza(ATipoItem, AItem,
        conversaAtual.MaiorValor);

    // --Inserindo o segundo sabor com o mesmo IDInc do primeiro

    BotDao.InsereItemPedido(AItem, AIDPedido, conversaAtual.IDInc,
      conversaAtual.MaiorValor, ATipoItem, ADoisSabores, AObsItem);

    // --Atualizando campo itemPedido_contatenado, e itemPedido_maiorValor com os dois sabores escolhidos
    BotDao.AtualizaCamposItemPedido(conversaAtual.IDInc, date, conversaAtual.id,
      conversaAtual.MaiorValor, ATipoItem);
    // --

    AText := AText + Inject1.Emoticons.AtendenteM + 'Item incluído no *pedido*!'
      + Inject1.Emoticons.Check2 + '\n';
    AText := AText + 'Por favor *digite* um número como opção:  \n\n';

    // opcoes
    BotDao.qry_empresa.close;
    BotDao.qry_empresa.Open;
    if (BotDao.qry_empresaEMP_RAZAO_SOCIAL.AsString = 'ZE PILEQUE') then
    begin
      AText := AText + Inject1.Emoticons.Um + ' ' + Label1.Caption + '\n';
      AText := AText + Inject1.Emoticons.Dois + ' ' + Label2.Caption + '\n';
    end
    else
    begin
      if (BotDao.qry_empresaEMP_CNPJ.AsString = '26537298000167') then
        AText := AText + Inject1.Emoticons.Um + ' Tabela de Preços \n'
      else
        AText := AText + Inject1.Emoticons.Um + ' Cardápio \n';

      AText := AText + Inject1.Emoticons.Dois + ' ' + Label1.Caption + '\n';
      AText := AText + Inject1.Emoticons.tres + ' ' + Label2.Caption + '\n';
    end;

    AText := AText + Inject1.Emoticons.seis + ' Revisar meu pedido \n';
    AText := AText + Inject1.Emoticons.sete +
      ' Quero finalizar meu pedido, tudo certo!';

    // AText := AText + MENSAGEM_TEMPO_PEDIDO;
    EnviarMensagem(1, format(AText, [Inject1.Emoticons.Relogio]));
  end;

  BotDao.qrydados.close;
end;

procedure TFrmScravUP.EnviarMenu_PrincipalPedidoDUO(AItem: integer;
  AIDPedido: integer; ATipoItem: string = ''; ADoisSabores: string = '';
  ObsItem: string = '');
var
  AText: String;
begin
  conversaAtual.MaiorValor := BotDao.verificaValorPizza(ATipoItem, AItem,
    conversaAtual.MaiorValor);

  // --Inserindo o segundo sabor com o mesmo IDInc do primeiro

  BotDao.InsereItemPedido(AItem, AIDPedido, conversaAtual.IDInc,
    conversaAtual.MaiorValor, ATipoItem, ADoisSabores, ObsItem);
  // --

  // --Atualizando campo itemPedido_contatenado, e itemPedido_maiorValor com os dois sabores escolhidos
  BotDao.AtualizaCamposItemPedido(conversaAtual.IDInc, date, conversaAtual.id,
    conversaAtual.MaiorValor, ATipoItem);

  // --

  AText := AText + Inject1.Emoticons.AtendenteM + 'Item incluído no *pedido*!' +
    Inject1.Emoticons.Check2 + '\n';
  AText := AText + 'Por favor *DIGITE* um número como opção:  \n\n';

  // opcoes
  BotDao.qry_empresa.close;
  BotDao.qry_empresa.Open;
  if (BotDao.qry_empresaEMP_RAZAO_SOCIAL.AsString = 'ZE PILEQUE') then
  begin
    AText := AText + Inject1.Emoticons.Um + ' ' + Label1.Caption + '\n';
    AText := AText + Inject1.Emoticons.Dois + ' ' + Label2.Caption + '\n';
  end
  else
  begin

    if (BotDao.qry_empresaEMP_CNPJ.AsString = '26537298000167') then
      AText := AText + Inject1.Emoticons.Um + ' Tabela de Preços \n'
    else
      AText := AText + Inject1.Emoticons.Um + ' Cardápio \n';

    AText := AText + Inject1.Emoticons.Dois + ' ' + Label1.Caption + '\n';
    AText := AText + Inject1.Emoticons.tres + ' ' + Label2.Caption + '\n';
  end;

  AText := AText + Inject1.Emoticons.seis + ' Revisar meu pedido \n';
  AText := AText + Inject1.Emoticons.sete +
    ' Quero finalizar meu pedido, tudo certo!';

  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(1, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.EnviarMenu_processaEndereco(AEndereco: string);
var
  AText: String;
begin
  // Gravando endereco do cliente
  conversaAtual.EnderecoCliente := AEndereco;

  AText := AText + Inject1.Emoticons.AtendenteM + ' *' + conversaAtual.Nome +
    '* DIGITE uma Opção para confirmar o endereço por favor. \n\n';
  AText := AText + AEndereco + '\n\n';

  AText := AText + 'Confirma?\n';
  AText := AText + Inject1.Emoticons.Um + ' *Sim*\n';
  AText := AText + Inject1.Emoticons.Dois + ' *Não*\n';

  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(13, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.EnviarMenu_removerItem(AIDPedidoRemove: integer;
  AData: TDate; AIDCliente: string);
var
  AText: String;
begin
  // Objeto Items recebendo o array de códigos
  conversaAtual.Items := BotDao.preparaRemocaoItemPedido(AIDPedidoRemove, AData,
    AIDCliente);

  if (conversaAtual.Items) = nil then
  begin
    Enviar_finalizarPedido(AIDPedidoRemove, date, AIDCliente);
  end
  else
  begin
    AText := Inject1.Emoticons.AtendenteM +
      'Digite o *CÓDIGO* correspondente ao *item* que deseja remover do seu pedido: \n\n';
    // AText := AText + BotDAO.listaItensParaRemocaoPedido(AIDPedidoRemove, AData, AIDCliente);
    AText := AText + BotDao.revisarPedido(AIDPedidoRemove, AData, AIDCliente);
    AText := AText + MENSAGEM_VOLTAR_INICIO;
    // AText := AText + MENSAGEM_TEMPO_PEDIDO;
    EnviarMensagem(4, format(AText, [Inject1.Emoticons.Relogio]));
  end;
end;

procedure TFrmScravUP.EnviarMenu_segundoSabor(AItem: integer;
  AIDPedido: integer; ATipoItem: string = ''; ADoisSabores: string = '');
var
  AText: string;
begin
  // Inserindo o primeiro sabor

  conversaAtual.MaiorValor := 0;
  // Zero o MaiorValor para não confundir os pedidos DUO

  // --Aqui incremento o IDInc para que não se repitam. Essencial para pedidos DUO(Dois sabores)
  conversaAtual.IDInc := (conversaAtual.IDInc) + 1;
  // --

  conversaAtual.MaiorValor := BotDao.verificaValorPizza(ATipoItem, AItem,
    conversaAtual.MaiorValor);

  BotDao.InsereItemPedido(AItem, AIDPedido, conversaAtual.IDInc,
    conversaAtual.MaiorValor, ATipoItem, ADoisSabores);

  AText := Inject1.Emoticons.AtendenteM +
    'Agora, digite o *CÓDIGO* correspondente ao *segundo sabor*: \n\n';
  AText := AText + 'Segundo sabor Pizza:*\n\n';
  AText := AText + BotDao.ListaMenuPizzaDivide;
  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(15, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.EnviarMenu_solicitaLocalizacao;
var
  AText: String;
begin
  AText := Inject1.Emoticons.AtendenteM +
    'Ok. Envie agora pelo seu CELULAR clique no ' + Inject1.Emoticons.ClipPapel
    + ' e anexe sua localização na conversa. Se estiver no computador digite INICIO e use outra opção de endereço para finalizar.'
    + '\n';
  AText := AText + MENSAGEM_VOLTAR_INICIO;

  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(8, format(AText, [Inject1.Emoticons.Relogio]),
    ExtractFileDir(Application.ExeName) + '\Img\localizacao.jpeg', 1);
end;

procedure TFrmScravUP.EnviarMenu_solicitarEndereco;
var
  AText: String;
begin
  AText := Inject1.Emoticons.AtendenteM +
    'Por favor digite agora o seu endereço nessa ordem: *NOME DA RUA, NÚMERO, BAIRRO, PONTO DE REFERÊNCIA*. \n\n';
  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(12, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.EnviarMenu_pizza(ATipo: string);
var
  AText: String;
begin
  // Objeto Items recebendo o array de códigos das pizzas
  AText := Inject1.Emoticons.AtendenteM +
    ' Digite o código de um dos itens abaixo para incluir no pedido: \n\n';
  conversaAtual.Items := BotDao.ListaOpcoesPizza;

  // Gravando o tamanho da pizza
  conversaAtual.tipo := 'Grande'; // tamanhoPizza
  AText := AText + BotDao.ListaMenuPizza;

  if FrmServidor.DUASOPCOES = 'S' then
    AText := AText + '\n\n' + Inject1.Emoticons.PazEAmor + ' Para pedir um(a) '
      + Label2.Caption + ' de *dois sabores* digite *0*';

  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(2, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.EnviarMenu_primeiroSabor;
var
  AText: String;
begin
  AText := Inject1.Emoticons.AtendenteM +
    'Digite o *CÓDIGO* correspondente ao *primeiro sabor*: \n\n';
  AText := AText + 'Primeiro sabor Pizza: *\n\n';
  // tamanhoPizza
  AText := AText + BotDao.ListaMenuPizzaDivide;
  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(14, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.EnviarMenu_Principal(AData: TDate; AIDCliente: string);
var
  AText: String;
begin
  conversaAtual.Situacao := saEmAtendimento;

  // Caso o cliente digite INÍCIO sem informar o segundo sabor da pizza
  if conversaAtual.Etapa = 15 then
    BotDao.CancelaItemDUO(conversaAtual.IDInc);

  conversaAtual.IDPedido := BotDao.ConsultaPedido(AData, AIDCliente);
  BotDao.qry_empresa.Open;

  if conversaAtual.IDPedido > 0 then
  begin
    AText := AText + Inject1.Emoticons.AtendenteM + 'Olá novamente *' +
      conversaAtual.Nome + '*! \n';
    AText := AText + 'Você está no Atendimento Automático *' +
      BotDao.qry_empresaEMP_FANTASIA.AsString + '*' +
      Inject1.Emoticons.CarrinhoCompras + ' \n';

    if FrmServidor.edtLInk.Text <> '' then
    begin
      AText := AText + '\n';
      if FrmServidor.CELULAR = 'N' then
        AText := AText + Inject1.Emoticons.CarrinhoCompras +
          '*FAÇA SEU PEDIDO CLICANDO AQUI:* ' + FrmServidor.edtLInk.Text + ' \n'
      else
        AText := AText + Inject1.Emoticons.CarrinhoCompras +
          '*FAÇA SEU PEDIDO CLICANDO AQUI:* ' + FrmServidor.edtLInk.Text +
          '&telefone=' + trim(copy(conversaAtual.Telefone, 3, 15)) + ' \n';

    end;

    AText := AText +
      'Se você tiver alguma dificuldade para fazer o pedido ligue: *' +
      BotDao.qry_empresaEMP_TELEFONE.AsString + '*' +
      Inject1.Emoticons.EnviarCel + ' \n';

    // AText := AText + 'Seu pedido é o número: *' +
    // conversaAtual.IDPedido.ToString + '*\n\n';
    if NOT FrmServidor.CHECKBOX4.CHECKED then
    BEGIN

      if FrmServidor.edtLInk.Text <> '' then
        AText := AText + 'Ou se preferir *DIGITE* um número como opção:  \n\n'
      ELSE
        AText := AText + 'Por favor *DIGITE* um número como opção:  \n\n';

      // opcoes
      BotDao.qry_empresa.close;
      BotDao.qry_empresa.Open;
      if (BotDao.qry_empresaEMP_RAZAO_SOCIAL.AsString = 'ZE PILEQUE') then
      begin
        AText := AText + Inject1.Emoticons.Um + ' ' + Label1.Caption + '\n';
        AText := AText + Inject1.Emoticons.Dois + ' ' + Label2.Caption + '\n';
      end
      else
      begin

        if (BotDao.qry_empresaEMP_CNPJ.AsString = '26537298000167') then
          AText := AText + Inject1.Emoticons.Um + ' Tabela de Preços \n'
        else
          AText := AText + Inject1.Emoticons.Um + ' Cardápio \n';

        AText := AText + Inject1.Emoticons.Dois + ' ' + Label1.Caption + '\n';
        AText := AText + Inject1.Emoticons.tres + ' ' + Label2.Caption + '\n';
      end;

      // AText := AText + Inject1.Emoticons.seis + ' Revisar meu pedido \n';
      // AText := AText + Inject1.Emoticons.sete +
      // ' Quero finalizar meu pedido, tudo certo!';
    END;

    if NOT FrmServidor.CHECKBOX4.CHECKED then
      AText := AText + MENSAGEM_TEMPO_PEDIDO;

    EnviarMensagem(1, format(AText, [Inject1.Emoticons.Relogio]));
  end
  else
  begin
    // Armazenando o ID do pedido
    conversaAtual.IDPedido := BotDao.novoPedido(AData, AIDCliente,
      conversaAtual.Nome);

    AText := AText + Inject1.Emoticons.AtendenteM + 'Olá *' +
      conversaAtual.Nome + '*!\n';
    AText := AText + 'Você está no Atendimento Automático *' +
      BotDao.qry_empresaEMP_FANTASIA.AsString + '*' +
      Inject1.Emoticons.CarrinhoCompras + ' \n';

    if FrmServidor.edtLInk.Text <> '' then
    begin
      AText := AText + '\n';

      if FrmServidor.CELULAR = 'N' then
        AText := AText + Inject1.Emoticons.CarrinhoCompras +
          '*FAÇA SEU PEDIDO CLICANDO AQUI:* ' + FrmServidor.edtLInk.Text + ' \n'
      else
        AText := AText + Inject1.Emoticons.CarrinhoCompras +
          '*FAÇA SEU PEDIDO CLICANDO AQUI:* ' + FrmServidor.edtLInk.Text +
          '&telefone=' + trim(copy(conversaAtual.Telefone, 3, 15)) + ' \n';

    end;

    AText := AText +
      'Se você tiver alguma dificuldade para fazer o pedido ligue: *' +
      BotDao.qry_empresaEMP_TELEFONE.AsString + '*' +
      Inject1.Emoticons.EnviarCel + ' \n';

    // AText := AText + 'Seu pedido é o número: *' +
    // conversaAtual.IDPedido.ToString + '*\n\n';

    if NOT FrmServidor.CHECKBOX4.CHECKED then
    BEGIN

      if FrmServidor.edtLInk.Text <> '' then
        AText := AText + 'Ou se preferir *DIGITE* um número como opção:  \n\n'
      ELSE
        AText := AText + 'Por favor *DIGITE* um número como opção:  \n\n';


      // opcoes

      BotDao.qry_empresa.close;
      BotDao.qry_empresa.Open;
      if (BotDao.qry_empresaEMP_RAZAO_SOCIAL.AsString = 'ZE PILEQUE') then
      begin
        AText := AText + Inject1.Emoticons.Um + ' ' + Label1.Caption + '\n';
        AText := AText + Inject1.Emoticons.Dois + ' ' + Label2.Caption + '\n';
      end
      else
      begin

        if (BotDao.qry_empresaEMP_CNPJ.AsString = '26537298000167') then
          AText := AText + Inject1.Emoticons.Um + ' Tabela de Preços \n'
        else
          AText := AText + Inject1.Emoticons.Um + ' Cardápio \n';

        AText := AText + Inject1.Emoticons.Dois + ' ' + Label1.Caption + '\n';
        AText := AText + Inject1.Emoticons.tres + ' ' + Label2.Caption + '\n';
      end;

      // AText := AText + Inject1.Emoticons.seis + ' Revisar meu pedido \n';
      // AText := AText + Inject1.Emoticons.sete +
      // ' Quero FINALIZAR meu pedido, tudo certo!';
    end;
    if NOT FrmServidor.CHECKBOX4.CHECKED then
      AText := AText + MENSAGEM_TEMPO_PEDIDO;

    EnviarMensagem(1, format(AText, [Inject1.Emoticons.Relogio]));
  end;
end;

procedure TFrmScravUP.EnviarMenu_PrincipalADM;
var
  AText: String;
begin
  conversaAtual.Situacao := saEmAtendimento;

  AText := AText + Inject1.Emoticons.AtendenteM + 'Olá *' + conversaAtual.Nome
    + '*! \n';
  AText := AText + 'Você está no ScravUP *Delivery* menu ADM' +
    Inject1.Emoticons.Pizza + ' \n\n';
  AText := AText + 'Por favor *digite* um número como opção:  \n\n';
  AText := AText + TextoOpcoesSeteDias;

  EnviarMensagem(20, AText);
end;

procedure TFrmScravUP.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // Inject1.ShutDown();
end;

procedure TFrmScravUP.FormShow(Sender: TObject);
var
  AText: String;
  ABase64: TStringList;
  LInput, LOutput: TMemoryStream;
begin
  try
    ABase64 := TStringList.Create;
    LOutput := TMemoryStream.Create;

{$IFDEF VER330}
    Image1.Picture.loadFromStream(BotDao.MostrarCardapio);
{$ENDIF}
{$IFDEF VER320}
    Image1.Picture.loadFromStream(BotDao.MostrarCardapio);
{$ENDIF}
{$IFDEF VER310}
    Image1.Picture.Bitmap.loadFromStream(BotDao.MostrarCardapio);
{$ENDIF}
{$IFDEF VER300}
    Image1.Picture.Bitmap.loadFromStream(BotDao.MostrarCardapio);
{$ENDIF}
  finally
    BotDao.qry_grupos.Open;

    if FrmServidor.DESCRICAOGRUPO1 <> '' then
      Label1.Caption := FrmServidor.DESCRICAOGRUPO1;

    if FrmServidor.DESCRICAOGRUPO2 <> '' then
      Label2.Caption := FrmServidor.DESCRICAOGRUPO2;
  end;

end;

function TFrmScravUP.TextoOpcoesSeteDias: string;
var
  I: integer;
  AData: TDate;
begin
  AData := Now - 6;
  for I := -6 to 0 do
  begin
    case I of
      - 6:
        Result := Result + Inject1.Emoticons.Um;
      -5:
        Result := Result + Inject1.Emoticons.Dois;
      -4:
        Result := Result + Inject1.Emoticons.tres;
      -3:
        Result := Result + Inject1.Emoticons.quatro;
      -2:
        Result := Result + Inject1.Emoticons.cinco;
      -1:
        Result := Result + Inject1.Emoticons.seis;
      0:
        Result := Result + Inject1.Emoticons.sete;
    end;
    Result := Result + FormatDateTime('DD/MM/YYYY dddd', AData - I) + '\n';
  end;
end;

procedure TFrmScravUP.Bloqueados1Click(Sender: TObject);
begin
  frmBlackList.showModal;
end;

procedure TFrmScravUP.EnviarMenu_confirmaExclusaoItem(AIDItem: string);
var
  AText: String;
begin

  BotDao.confirmaRemocaoItemPedido(AIDItem);

  AText := AText + Inject1.Emoticons.AtendenteM +
    'Item *removido* do seu pedido com sucesso! Por favor, *finalize* seu pedido. \n\n';
  AText := AText + Inject1.Emoticons.SetaDireita +
    'Para finalizar o pedido digite *FIM*\n\n';
  AText := AText + Inject1.Emoticons.SetaDireita +
    'Para remover mais itens digite *REMOVER*';
  AText := AText + MENSAGEM_VOLTAR_INICIO;
  AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(3, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.EnviarMenu_etapaFinal(AObservacoes: string);
var
  AText: String;
begin
  // Armazenando observações do pedido
  BotDao.atualizaPedido(conversaAtual.IDPedido, conversaAtual.EnderecoCliente,
    conversaAtual.formaPGT, AObservacoes, conversaAtual.id, date);

  AText := AText + Inject1.Emoticons.LoiraOla +
    ' Seu pedido foi realizado com *sucesso* e já estamos preparando tudo!\n\n';
  // AText := AText + Inject1.Emoticons.Check2 + ' Número do seu pedido: *' +
  // formatFloat('0000', conversaAtual.IDPedido) + '*\n\n';
  AText := AText + Inject1.Emoticons.Check2 + ' Observações do pedido: *' +
    AObservacoes + '*\n\n';
  AText := AText + Inject1.Emoticons.Chegada + ' Será entregue no endereço:\n';
  AText := AText + conversaAtual.EnderecoCliente + '\n\n';
  AText := AText + Inject1.Emoticons.Lupa +
    ' Para entrar em contato novamente aguarde 5 Minutos. \n\n';

  AText := AText + Inject1.Emoticons.Lupa + ' Obrigado e volte sempre!';

  EnviarMensagem(0, AText, ExtractFilePath(Application.ExeName) +
    'img\enviado.jpg', 1);
end;

procedure TFrmScravUP.EnviarMenu_formaPagamento(AIDPedido: integer;
  AEndereco: string = '');
var
  AText: String;
begin
  if conversaAtual.Resposta = '4' then
  begin
    BotDao.qrydados.close;
    BotDao.qrydados.SQL.Text := 'SELECT * FROM TB_PESSOA WHERE PES_CELULAR = ' +
      quotedstr(trim(copy(conversaAtual.Telefone, 3, 10)));
    BotDao.qrydados.Open;

    if BotDao.qrydados.RecordCount > 0 then
      conversaAtual.EnderecoCliente := BotDao.qrydados.FieldByName
        ('PES_ENDERECO').AsString
  end
  else
  begin
    if AEndereco <> '' then
      conversaAtual.EnderecoCliente := AEndereco
    else
      conversaAtual.EnderecoCliente := 'Irei buscar no estabelecimento';
  end;

  AText := AText + Inject1.Emoticons.AtendenteM +
    ' Qual a *forma de pagamento?*\n\n';
  AText := AText + Inject1.Emoticons.Um + ' *Dinheiro*\n';
  AText := AText + Inject1.Emoticons.Dois + ' *Cartão*';

  BotDao.qry_empresa.close;
  BotDao.qry_empresa.Open;

  if (BotDao.qry_empresaEMP_CNPJ.AsString = '26537298000167') then
  begin
    AText := AText + '\n' + Inject1.Emoticons.tres + ' *Boleto Bancário*';
  end;
  BotDao.qry_empresa.close;

  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(10, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.EnviarMenu_localizacao(vLat, vLng: string);
var
  AText, ACoordenadas, EnderecoTexto: string;
  Objeto: TJSONObject;
  ParRows: TJSONPair;
  ArrayRows: TJSONArray;
begin
  ACoordenadas := StringReplace(vLat, ',', '.', [rfReplaceAll]) + ',' +
    StringReplace(vLng, ',', '.', [rfReplaceAll]);

  // NÃO ESQUEÇA DE INFORMAR A SUA API KEY DO GOOGLE MATRIX DISTANCE
  RESTClient1.BaseURL :=
    'https://maps.googleapis.com/maps/api/distancematrix/json?units=imperial&origins='
    + ACoordenadas + '&destinations=' + ACoordenadas +
    '&key=AIzaSyA3lQ4AGVH6yD6S_lNSQeNVTfYqBDgAEIk';
  // NÃO ESQUEÇA DE INFORMAR A SUA API KEY DO GOOGLE MATRIX DISTANCE

  RESTRequest1.Execute;

  Objeto := RESTResponse1.JSONValue as TJSONObject;
  ParRows := Objeto.Get('origin_addresses');
  ArrayRows := ParRows.JSONValue as TJSONArray;
  EnderecoTexto := ArrayRows.Items[0].value;

  AText := AText + Inject1.Emoticons.AtendenteM +
    'Por favor *confira os dados*: \n\n';
  AText := AText + Inject1.Emoticons.Lupa + ' *Endereço via localização*:\n ' +
    EnderecoTexto + '\n\n';
  AText := AText + 'Confirma o endereço acima? \n';
  AText := AText + Inject1.Emoticons.Um + ' *Sim* \n';
  AText := AText + Inject1.Emoticons.Dois + ' *Não* \n';
  AText := AText + Inject1.Emoticons.SetaDireita +
    ' Ou Complemente seu endereço, corrigindo o NÚMERO DE ENTREGA, NUMERO DO APTO, horário de Entrega, ou alguma referência.\n';

  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  conversaAtual.EnderecoCliente := EnderecoTexto;

  EnviarMensagem(9, format(AText, [Inject1.Emoticons.Relogio]),
    ExtractFilePath(Application.ExeName) + 'img\google.jpg', 1);
end;

procedure TFrmScravUP.EnviarMenu_bebidas(ATipo: string);
var
  AText: String;
begin
  // Objeto Items recebendo o array de códigos das bebidas
  conversaAtual.Items := BotDao.ListaOpcoesBebidas;

  // Gravando o tipo
  conversaAtual.tipo := ATipo;

  AText := Inject1.Emoticons.AtendenteM +
    'Digite o *número* correspondente a bebida desejada: \n\n';
  AText := AText + ' ' + Label1.Caption + '\n';
  AText := AText + BotDao.ListaMenuBebida + '\n';
  // Atext := Atext + '\n\n' + Inject1.Emoticons.PazEAmor  + ' Para pedir pizza de *dois sabores* digite *0*';
  AText := AText + MENSAGEM_VOLTAR_INICIO;
  // AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(2, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.EnviarMenu_confirmaEndereco(AIDPedido: integer);
begin
  // BotDAO.atualizaEnderecoEntrega(AIDPedido, ConversaAtual.EnderecoCliente);
  EnviarMenu_formaPagamento(AIDPedido, conversaAtual.EnderecoCliente);
end;

procedure TFrmScravUP.EnviarAvisoInativo(AIDPedido: integer);
var
  AText: String;
begin
  if BotDao.verificaStatusPedido(AIDPedido) then
  begin
    if not FrmServidor.CHECKBOX4.CHECKED then
    begin
      AText := AText + Inject1.Emoticons.LoiraAteLogo + ' *' +
        conversaAtual.Nome +
        '* Seu tempo de atendimento acabou. Pedido *cancelado*.\n';
      AText := AText + MENSAGEM_VOLTAR_INICIO;
      EnviarMensagem(0, AText);
    end;
  end;
end;

procedure TFrmScravUP.EnviarAvisoOpcaoInvalida;
var
  AText: String;
begin
  AText := AText + Inject1.Emoticons.LoiraTriste + Inject1.Emoticons.duvida +
    ' Desculpe, sua resposta *não é válida*. Ainda estou aprendendo novos vocabulários..rsrs\n\n';
  AText := AText + 'Tente novamente ou digite *Início* para recomeçar';
  AText := AText + MENSAGEM_TEMPO_PEDIDO;
  EnviarMensagem(conversaAtual.Etapa,
    format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.enviarEnderecoEntrega;
var
  AText: String;
begin

  BotDao.qrydados.close;
  BotDao.qrydados.SQL.Text := 'SELECT * FROM TB_PESSOA WHERE PES_CELULAR = ' +
    quotedstr(trim(copy(conversaAtual.Telefone, 3, 10)));
  BotDao.qrydados.Open;

  if (BotDao.qrydados.RecordCount > 0) and
    (BotDao.qrydados.FieldByName('PES_ENDERECO').AsString <>
    'Irei buscar no estabelecimento') then
    AText := AText + '*Encontramos seu endereço! Digite a opção* ' +
      Inject1.Emoticons.quatro + ' *para usá-lo !* \n';

  AText := AText + Inject1.Emoticons.AtendenteM +
    ' Por favor, *DIGITE* uma opção de entrega.\n\n';

  AText := AText + Inject1.Emoticons.Um + ' Irei digitar o meu endereço\n';
  AText := AText + Inject1.Emoticons.Dois + ' Irei buscar no estabelecimento\n';
  // AText := AText + Inject1.Emoticons.tres + ' Irei digitar o meu endereço\n';

  if (BotDao.qrydados.RecordCount > 0) and
    (BotDao.qrydados.FieldByName('PES_ENDERECO').AsString <>
    'Irei buscar no estabelecimento') then
    AText := AText + Inject1.Emoticons.quatro + ' ' + '*' +
      BotDao.qrydados.FieldByName('PES_ENDERECO').AsString + '*\n';

  AText := AText + MENSAGEM_VOLTAR_INICIO;

  EnviarMensagem(7, format(AText, [Inject1.Emoticons.Relogio]));
end;

procedure TFrmScravUP.GestorInteracao(conversa: TBotConversa);
var
  I: integer;
begin
  conversaAtual := conversa;

  Memo1.Lines.Add(FormatDateTime('DD/MM/YYYY HH:NN:SS', Now) + ' - ' +
    conversa.Nome + '(' + conversa.Telefone + ') ' + #13 +
    GetEnumName(TypeInfo(TSituacaoConversa), integer(conversa.Situacao)));
  Memo1.Lines.Add('---------------');

  FrmServidor.log.Lines.Add(FormatDateTime('DD/MM/YYYY HH:NN:SS', Now) + ' - ' +
    conversa.Nome + '(' + conversa.Telefone + ') ' + #13 +
    GetEnumName(TypeInfo(TSituacaoConversa), integer(conversa.Situacao)));
  FrmServidor.log.Lines.Add('---------------');

  case conversa.Situacao of
    saNova:
      begin
        case conversa.TipoUsuario of
          tpCliente:
            if BotDao.verificaListaNegra(conversa.Telefone) then
              EnviarMensagem_listaNegra
            else
              EnviarMenu_Principal(date, conversa.id);
          tpAdm:
            EnviarMenu_PrincipalADM;
        end;
      end;

    saEmAtendimento:
      begin
        // Retomada do menu inicial
        if (Pos(UpperCase(conversa.Resposta), 'INICIO.INÍCIO.INíCIO') > 0) then
        begin
          case conversa.TipoUsuario of
            tpCliente:
              EnviarMenu_Principal(date, conversa.id);
            tpAdm:
              EnviarMenu_PrincipalADM;
          end;
        end
        else
        begin
          case conversa.Etapa of
            1:
              begin
                // Tratando a resposta
                case AnsiIndexStr(conversa.Resposta,
                  ['1', '2', '3', '4', '5', '6', '7']) of
                  0:
                    begin
                      if NOT FrmServidor.CHECKBOX4.CHECKED then
                      begin
                        BotDao.qry_empresa.close;
                        BotDao.qry_empresa.Open;
                        if (BotDao.qry_empresaEMP_RAZAO_SOCIAL.AsString =
                          'ZE PILEQUE') then
                          EnviarMenu_bebidas('Bebida')
                        else
                          Enviar_cardapio;
                        // Enviar_cardapio;
                      end
                      else
                        EnviarMenu_Principal(date, conversa.id);
                    end;
                  1:
                    begin
                      if NOT FrmServidor.CHECKBOX4.CHECKED then
                      begin
                        BotDao.qry_empresa.close;
                        BotDao.qry_empresa.Open;
                        if (BotDao.qry_empresaEMP_RAZAO_SOCIAL.AsString =
                          'ZE PILEQUE') then
                          EnviarMenu_pizza('Grande')
                        else
                          EnviarMenu_bebidas('Bebida');
                      end
                      else
                        EnviarMenu_Principal(date, conversa.id);

                    end;
                  2:
                    begin
                      if NOT FrmServidor.CHECKBOX4.CHECKED then
                      begin
                        BotDao.qry_empresa.close;
                        BotDao.qry_empresa.Open;
                        if (BotDao.qry_empresaEMP_RAZAO_SOCIAL.AsString =
                          'ZE PILEQUE') then
                          EnviarAvisoOpcaoInvalida
                        else
                          EnviarMenu_pizza('Grande');
                      end
                      else
                        EnviarMenu_Principal(date, conversa.id);
                    end;
                  3:
                    if NOT FrmServidor.CHECKBOX4.CHECKED then
                      EnviarAvisoOpcaoInvalida
                    else
                      EnviarMenu_Principal(date, conversa.id);

                  4:
                    if NOT FrmServidor.CHECKBOX4.CHECKED then
                      EnviarAvisoOpcaoInvalida
                    else
                      EnviarMenu_Principal(date, conversa.id);
                  5:
                    if NOT FrmServidor.CHECKBOX4.CHECKED then
                      Enviar_revisaoPedido(conversa.IDPedido, date, conversa.id)
                    else
                      EnviarMenu_Principal(date, conversa.id);
                  6:
                    if NOT FrmServidor.CHECKBOX4.CHECKED then
                      Enviar_finalizarPedido(conversa.IDPedido, date,
                        conversa.id)
                    else
                      EnviarMenu_Principal(date, conversa.id);
                else
                  if NOT FrmServidor.CHECKBOX4.CHECKED then
                  begin
                    if conversaAtual.Resposta <> '' then
                      EnviarAvisoOpcaoInvalida;
                  end
                  else
                    EnviarMenu_Principal(date, conversa.id);
                end;
              end;

            2:
              begin

                if UpperCase(conversa.Resposta) = '0' then
                begin
                  // Pizza Dois sabores
                  if FrmServidor.DUASOPCOES = 'S' then
                    EnviarMenu_primeiroSabor
                  else
                    EnviarAvisoOpcaoInvalida;
                end
                else
                begin
                  if conversaAtual.tipo = 'Bebida' then
                  begin
                    EnviarMenu_PrincipalPedido(StrToint(conversa.Resposta),
                      conversaAtual.IDPedido, conversaAtual.tipo);
                    exit;
                  end;

                  if conversaAtual.tipo = 'Grande' then
                  begin
                    EnviarMenu_ObservacoesItem(conversa.Resposta);
                    exit;
                  end;

                  if conversa.Resposta <> '' then // incluir OBS
                    EnviarAvisoOpcaoInvalida;

                end;
              end;

            // Lista itens à serem removidos
            3:
              if UpperCase(conversa.Resposta) = 'REMOVER' then
              begin
                EnviarMenu_removerItem(conversa.IDPedido, date, conversa.id);
              end
              else if UpperCase(conversa.Resposta) = 'FIM' then
              begin
                // Finalizar pedido
                enviarEnderecoEntrega;
              end
              else if conversa.Resposta <> '' then
                EnviarAvisoOpcaoInvalida;

            // Confirma remoção do item
            4:
              if conversa.Items.IndexOf(UpperCase(conversa.Resposta)) > -1 then
              begin
                EnviarMenu_confirmaExclusaoItem(conversa.Resposta);
              end
              else if conversa.Resposta <> '' then
                EnviarAvisoOpcaoInvalida;

            // Finalizar pedido
            6:
              if UpperCase(conversa.Resposta) = 'FIM' then
              begin
                enviarEnderecoEntrega;
              end
              else
              begin
                EnviarAvisoOpcaoInvalida;
              end;

            // Escolha do local de entrega
            7:
              case AnsiIndexStr(conversa.Resposta, ['1', '2', '3', '4']) of
                0:
                  EnviarMenu_solicitarEndereco;
                1:
                  EnviarMenu_formaPagamento(conversa.IDPedido,
                    conversa.EnderecoCliente);
                2:
                  EnviarMenu_solicitarEndereco;

                3:
                  EnviarMenu_formaPagamento(conversa.IDPedido,
                    conversa.EnderecoCliente);

              else
                if conversa.Resposta <> '' then
                  EnviarAvisoOpcaoInvalida;
              end;

            // Processa localização
            8:
              if (conversa.Lat <> 0) and (conversa.Lng <> 0) then
              begin
                EnviarMenu_localizacao(conversa.Lat.ToString,
                  conversa.Lng.ToString);
              end
              else if conversa.Resposta <> '' then
                EnviarAvisoOpcaoInvalida;

            // Valida localização
            9:
              begin
                if UpperCase(conversa.Resposta) = 'SIM' then
                begin
                  EnviarMenu_formaPagamento(conversa.IDPedido,
                    conversa.EnderecoCliente);
                  exit;
                end
                else if (Pos(UpperCase(conversa.Resposta), 'NÃO.NAO.NãO') > 0)
                then
                begin
                  EnviarMenu_solicitaLocalizacao;
                  exit;
                end
                else
                begin
                  conversaAtual.EnderecoCliente := conversaAtual.EnderecoCliente
                    + ' - ' + conversa.Resposta;
                  EnviarMenu_formaPagamento(conversa.IDPedido,
                    conversa.EnderecoCliente);
                  exit;
                end;

                case AnsiIndexStr(conversa.Resposta, ['1', '2']) of
                  0:
                    EnviarMenu_formaPagamento(conversa.IDPedido,
                      conversa.EnderecoCliente);
                  1:
                    EnviarMenu_solicitaLocalizacao;
                else
                  if conversa.Resposta <> '' then
                    EnviarAvisoOpcaoInvalida;
                end;
              end;

            // Forma de pagamento
            10:
              begin
                if UpperCase(conversa.Resposta) = 'DINHEIRO' then
                begin
                  EnviarMenu_Observacoes('DINHEIRO');
                  exit
                end
                else if (Pos(UpperCase(conversa.Resposta),
                  'CARTÃO.CARTAO.CARTãO') > 0) then
                begin
                  EnviarMenu_Observacoes('CARTÃO');
                  exit
                end
                else if (Pos(UpperCase(conversa.Resposta),
                  'BOLETO.BOLETO BANCARIO.BOLETO BANCÁRIO') > 0) then
                begin
                  EnviarMenu_Observacoes('BOLETO BANCÁRIO');
                  exit
                end;

                case AnsiIndexStr(conversa.Resposta, ['1', '2', '3']) of
                  0:
                    EnviarMenu_Observacoes('DINHEIRO');
                  1:
                    EnviarMenu_Observacoes('CARTÃO');
                  2:
                    EnviarMenu_Observacoes('BOLETO BANCÁRIO');
                else
                  if conversa.Resposta <> '' then
                    EnviarAvisoOpcaoInvalida;
                end;
              end;

            // Etapa final
            11:
              if conversa.Resposta <> '' then
              begin
                EnviarMenu_etapaFinal(conversa.Resposta);
              end;

            // Processa endereço manual
            12:
              if length(conversa.Resposta) >= 20 then
                EnviarMenu_processaEndereco(conversa.Resposta)
              else
                EnviarAvisoOpcaoInvalida;

            // Confirma endereço manual
            13:
              begin
                if UpperCase(conversa.Resposta) = 'SIM' then
                begin
                  EnviarMenu_confirmaEndereco(conversa.IDPedido);
                  exit;
                end
                else if (Pos(UpperCase(conversa.Resposta), 'NÃO.NAO.NãO') > 0)
                then
                begin
                  EnviarMenu_solicitarEndereco;
                  exit;
                end;

                case AnsiIndexStr(conversa.Resposta, ['1', '2']) of
                  0:
                    EnviarMenu_confirmaEndereco(conversa.IDPedido);
                  1:
                    EnviarMenu_solicitarEndereco;
                else
                  if conversa.Resposta <> '' then
                    EnviarAvisoOpcaoInvalida;
                end;
              end;

            // Pizza Dois sabores - Escolha do sabor 1
            14:
              if conversa.Items.IndexOf(UpperCase(conversa.Resposta)) > -1 then
              begin
                EnviarMenu_segundoSabor(StrToint(conversa.Resposta),
                  conversa.IDPedido, conversa.tipo, 'MEIO À MEIO');
                // tamanhoPizza
              end;

            // Pizza Dois sabores - Escolha do sabor 2
            15:
              if conversa.Items.IndexOf(UpperCase(conversa.Resposta)) > -1 then
              begin
                EnviarMenu_ObservacoesItemPizza(conversa.Resposta);
                // tamanhoPizza
              end;

            // Aqui, você pode implementar uma ação para o Administrador
            20:
              begin
                EnviarMenu_ObservacoesItem(conversa.Resposta);
              end;

            21:
              begin
                EnviarMenu_PrincipalPedido(conversaAtual.IDItem,
                  conversaAtual.IDPedido, conversaAtual.tipo, '',
                  conversa.Resposta);
              end;

            22:
              begin
                EnviarMenu_PrincipalPedidoDUO(conversaAtual.IDItem,
                  conversa.IDPedido, conversa.tipo, 'MEIO À MEIO',
                  conversa.Resposta);
                // tamanhoPizza
              end;

          end;
        end;
      end;

    saInativa:
      begin
        EnviarAvisoInativo(conversa.IDPedido);
      end;
  end;
end;

procedure TFrmScravUP.Inject1Connected(Sender: TObject);
var
  I: integer;
begin

  lblStatus.Caption := 'ONLINE';
  FrmServidor.Panel1.Caption := 'ONLINE';
  FrmServidor.TY.IconIndex := 0;

  if (FrmServidor.ROBO = 'S') or (trim(FrmServidor.ROBO) = '') then
  begin
    gestor := TBotManager.Create(Self);
    gestor.OnInteracao := GestorInteracao;
    gestor.Simultaneos := 20;
    gestor.SenhaADM := 'ADM123';
    // Defina aqui a senha o administrador do chatBot
    if FrmServidor.INATIVIDADE <> '' then
      gestor.TempoInatividade := (300 * StrToint(FrmServidor.INATIVIDADE))
    else
      gestor.TempoInatividade := (300 * 1000);

  end;

  if not Assigned(Sender) Then
    exit;

  try
    FrmWhastUP.TabSheet3.TabVisible := true;
    FrmWhastUP.TabSheet4.TabVisible := true;
  Except
  end;

  if (TInject(Sender).Status = Server_Connected) then
  begin
    FrmWhastUP.lblStatus.Caption := 'Online';
    FrmWhastUP.lblStatus.Font.Color := $0000AE11;
    FrmWhastUP.SpeedButton3.Enabled := true;
    FrmServidor.TY.IconIndex := 0;
    // for I := 0 to Screen.CustomFormCount - 1 do
    // begin
    // { O Form principal fica aberto, né!!! }
    // if Screen.CustomForms[I] <> Application.MainForm then
    // Screen.CustomForms[I].Hide;
    // end;

  end
  else
  begin
    FrmWhastUP.SpeedButton3.Enabled := false;
    FrmWhastUP.lblStatus.Caption := 'Offline';
    FrmWhastUP.lblStatus.Font.Color := $002894FF;
    FrmServidor.Panel1.Caption := 'OFFLINE';
    FrmServidor.Panel1.Font.Color := clBlack;

    FrmServidor.TY.IconIndex := 1;
  end;

  FrmWhastUP.StatusBar1.Panels[1].Text := lblStatus.Caption;
  FrmWhastUP.whatsOn.Visible := FrmWhastUP.SpeedButton3.Enabled;
  FrmWhastUP.lblNumeroConectado.Visible := FrmWhastUP.whatsOn.Visible;
  FrmWhastUP.whatsOff.Visible := Not FrmWhastUP.whatsOn.Visible;

  FrmWhastUP.Label3.Visible := false;
  case TInject(Sender).Status of
    Server_ConnectedDown:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
    Server_Disconnected:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
    Server_Disconnecting:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
    Server_Connected:
      FrmWhastUP.Label3.Caption := '';
    Server_Connecting:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Initializing:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Initialized:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
    Server_ConnectingNoPhone:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
    Server_ConnectingReaderCode:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
    Server_TimeOut:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Destroying:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Destroy:
      FrmWhastUP.Label3.Caption := TInject(Sender).StatusToStr;
  end;
  If FrmWhastUP.Label3.Caption <> '' Then
    FrmWhastUP.Label3.Visible := true;

  If TInject(Sender).Status in [Server_ConnectingNoPhone, Server_TimeOut] Then
  Begin
    if TInject(Sender).FormQrCodeType = Ft_Desktop then
    Begin
      if TInject(Sender).Status = Server_ConnectingNoPhone then
        Inject1.FormQrCodeStop;
    end
    else
    Begin
      if TInject(Sender).Status = Server_ConnectingNoPhone then
      Begin
        if not TInject(Sender).FormQrCodeShowing then
          TInject(Sender).FormQrCodeShowing := true;
      end
      else
      begin
        TInject(Sender).FormQrCodeReloader;
      end;
    end;
  end;
end;

procedure TFrmScravUP.Inject1GetStatus(Sender: TObject);
var
  I: integer;
begin
  if not Assigned(Sender) Then
    exit;

  try
    FrmWhastUP.TabSheet3.TabVisible := (Inject1.Status = Inject_Initialized);
    FrmWhastUP.TabSheet4.TabVisible := (Inject1.Status = Inject_Initialized);
  Except
  end;

  if (Inject1.Status = Inject_Initialized) then
  begin
    lblStatus.Caption := 'Online';
    lblStatus.Font.Color := $0000AE11;
    FrmWhastUP.lblStatus.Caption := 'Online';
    FrmWhastUP.lblStatus.Font.Color := $0000AE11;
    FrmWhastUP.SpeedButton3.Enabled := true;
    FrmServidor.Panel1.Caption := 'ONLINE';
    FrmServidor.Panel1.Font.Color := clgreen;
    FrmServidor.TY.IconIndex := 0;
    {
      if not FrmServidor.ButtonStart.Enabled then
      FrmServidor.TY.Hint := 'DataSnap: ON / WhatsAPP: ON'
      else
      FrmServidor.TY.Hint := 'DataSnap: OFF / WhatsAPP: ON'; }
  end
  else
  begin
    FrmWhastUP.SpeedButton3.Enabled := false;
    lblStatus.Caption := 'Offline';
    lblStatus.Font.Color := $002894FF;
    FrmWhastUP.lblStatus.Caption := 'Offline';
    FrmWhastUP.lblStatus.Font.Color := $002894FF;
    FrmServidor.Panel1.Caption := 'OFFLINE';
    FrmServidor.Panel1.Font.Color := clBlack;

    if not FrmServidor.ButtonStart.Enabled then
      FrmServidor.TY.Hint := 'DataSnap: ON / WhatsAPP: OFF'
    else
      FrmServidor.TY.Hint := 'DataSnap: OFF / WhatsAPP: OFF';

    FrmServidor.TY.IconIndex := 1;
  end;

  FrmWhastUP.StatusBar1.Panels[1].Text := lblStatus.Caption;
  FrmWhastUP.whatsOn.Visible := FrmWhastUP.SpeedButton3.Enabled;
  FrmWhastUP.lblNumeroConectado.Visible := FrmWhastUP.whatsOn.Visible;
  FrmWhastUP.whatsOff.Visible := Not FrmWhastUP.whatsOn.Visible;

  Label3.Visible := false;
  case TInject(Sender).Status of
    Server_ConnectedDown:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_Disconnected:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_Disconnecting:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_Connected:
      Label3.Caption := '';
    Server_Connecting:
      Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Initializing:
      Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Initialized:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_ConnectingNoPhone:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_ConnectingReaderCode:
      Label3.Caption := TInject(Sender).StatusToStr;
    Server_TimeOut:
      Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Destroying:
      Label3.Caption := TInject(Sender).StatusToStr;
    Inject_Destroy:
      Label3.Caption := TInject(Sender).StatusToStr;
  end;

  If TInject(Sender).Status in [Server_ConnectingNoPhone, Server_TimeOut] Then
  Begin
    if TInject(Sender).FormQrCodeType = Ft_Desktop then
    Begin
      if TInject(Sender).Status = Server_ConnectingNoPhone then
        Inject1.FormQrCodeStop;
    end
    else
    Begin
      if TInject(Sender).Status = Server_ConnectingNoPhone then
      Begin
        if not TInject(Sender).FormQrCodeShowing then
          TInject(Sender).FormQrCodeShowing := true;
      end
      else
      begin
        TInject(Sender).FormQrCodeReloader;
      end;
    end;
  end;
end;

procedure TFrmScravUP.Inject1GetUnReadMessages(const Chats: TChatList);
begin
  if (trim(FrmServidor.ROBO) = 'S') or (trim(FrmServidor.ROBO) = '') then
    gestor.AdministrarChatList(Inject1, Chats);
end;

procedure TFrmScravUP.Pedidoswhatsapp1Click(Sender: TObject);
begin
  frmPedidos.showModal;
end;

procedure TFrmScravUP.Sai1Click(Sender: TObject);
begin
  close;
end;

procedure TFrmScravUP.SpeedButton1Click(Sender: TObject);
begin
  if (trim(FrmServidor.ROBO) = 'S') or (trim(FrmServidor.ROBO) = '') then
  begin
    gestor := TBotManager.Create(Self);
    gestor.OnInteracao := GestorInteracao;
    gestor.Simultaneos := 20;
    gestor.SenhaADM := 'ADM123';
    // Defina aqui a senha o administrador do chatBot
    gestor.TempoInatividade := (300 * 1000);
  end;

  if not Inject1.Auth(false) then
  begin
    Inject1.FormQrCodeType := Ft_http;
    Inject1.FormQrCodeStart;
  end;

  if not Inject1.FormQrCodeShowing then
    Inject1.FormQrCodeShowing := true;
end;

procedure TFrmScravUP.SpeedButton2Click(Sender: TObject);
var
  idgrupo: string;
begin
  idgrupo := cxLookupComboBox1.EditValue;
  BotDao.qry_produtos.close;
  BotDao.qry_produtos.SQL.Text :=
    'select * from tb_produto where prd_STATUS = ''A'' and prd_grupo = '
    + idgrupo;
  BotDao.qry_produtos.Open;

  BotDao.qry_bebida.Open;

  BotDao.qry_produtos.first;

  while not BotDao.qry_produtos.eof do
  begin
    if not BotDao.qry_bebida.Locate('BEBIDA_ID',
      BotDao.qry_produtosPRD_ID.AsString, []) then
    begin
      BotDao.qry_bebida.Insert;
      BotDao.qry_bebidaBEBIDA_ID_MENU.value :=
        BotDao.qry_bebida.RecordCount + 1;
      BotDao.qry_bebidaBEBIDA_ID.value := BotDao.qry_produtosPRD_ID.value;
      BotDao.qry_bebidaBEBIDA_DESCRICAO.value :=
        BotDao.qry_produtosPRD_DESCRICAO.value;
      BotDao.qry_bebidaBEBIDA_VALOR.asfloat :=
        BotDao.qry_produtosPRD_PRECO_VENDA.asfloat;
      BotDao.qry_bebidaSTATUS.AsString := 'F';
      BotDao.qry_bebida.POST;
    end;

    BotDao.qry_produtos.next;
  end;
  BotDao.CN.Commit;
  ShowMessage(Label1.Caption + ' carregadas com sucesso!');
  BotDao.qry_bebida.first;

end;

procedure TFrmScravUP.SpeedButton3Click(Sender: TObject);
var
  LInput, LOutput: TMemoryStream;
begin
  if OpenPictureDialog1.Execute then
  begin
    try
      LInput := TMemoryStream.Create;
      Image1.Picture.LoadFromFile(OpenPictureDialog1.FileName);

{$IFDEF VER330}
      Image1.Picture.SaveToStream(LInput);
{$ENDIF}
{$IFDEF VER320}
      Image1.Picture.SaveToStream(LInput);
{$ENDIF}
{$IFDEF VER310}
      Image1.Picture.Bitmap.SaveToStream(LInput);
{$ENDIF}
{$IFDEF VER300}
      Image1.Picture.Bitmap.SaveToStream(LInput);
{$ENDIF}
      BotDao.RegistrarCardapio(LInput);

      LInput.Free;

      ShowMessage('Cardápio cadastrado com sucesso!');

    except
      on e: exception do
      begin
        ShowMessage('**** Falha ***** Tente outra imagem.');
      end;
    end;
  end;
end;

procedure TFrmScravUP.SpeedButton4Click(Sender: TObject);
var
  idgrupo: string;
begin
  idgrupo := cxLookupComboBox2.EditValue;
  BotDao.qry_produtos.close;
  BotDao.qry_produtos.SQL.Text :=
    'select * from tb_produto where prd_STATUS = ''A'' and prd_grupo = '
    + idgrupo;
  BotDao.qry_produtos.Open;

  BotDao.qry_pizza.Open;
  // BotDao.qry_pizza.EmptyDataSet;

  BotDao.qry_produtos.first;

  while not BotDao.qry_produtos.eof do
  begin
    if not BotDao.qry_pizza.Locate('PIZZA_ID',
      BotDao.qry_produtosPRD_ID.AsString, []) then
    begin
      BotDao.qry_pizza.Insert;
      BotDao.qry_pizzaPIZZA_ID_MENU.value := BotDao.qry_pizza.RecordCount + 1;
      BotDao.qry_pizzaPIZZA_ID.value := BotDao.qry_produtosPRD_ID.value;
      BotDao.qry_pizzaPIZZA_DESCRICAO.value :=
        BotDao.qry_produtosPRD_DESCRICAO.value;
      BotDao.qry_pizzaPIZZA_VALORGRANDE.asfloat :=
        BotDao.qry_produtosPRD_PRECO_VENDA.asfloat;
      BotDao.qry_pizzaSTATUS.AsString := 'F';
      BotDao.qry_pizza.POST;
    end;
    BotDao.qry_produtos.next;
  end;
  BotDao.CN.Commit;
  ShowMessage(Label2.Caption + ' carregadas com sucesso!');
  BotDao.qry_pizza.first;
end;

function TFrmScravUP.GetStrNumber(const S: string): string;
var
  vText: PChar;
begin
  vText := PChar(S);
  Result := '';

  while (vText^ <> #0) do
  begin
{$IFDEF UNICODE}
    if CharInSet(vText^, ['0' .. '9']) then
{$ELSE}
    if vText^ in ['0' .. '9'] then
{$ENDIF}
      Result := Result + vText^;

    Inc(vText);
  end;
end;

end.
