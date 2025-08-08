unit Funcoes;

interface

uses System.SysUtils, System.Classes, Datasnap.DSServer, Datasnap.DSAuth,
  Data.FireDACJSONReflect, Data.DB, Winapi.Messages, Vcl.Dialogs,
  FireDAC.Comp.Client, FireDAC.Stan.IntF, HTTPApp, windows, ExtCtrls;

type
{$METHODINFO ON}
  TFuncoes = class(TComponent)
  private
    function GetStrNumber(const S: string): string;

    { Private declarations }
  public
    { Public declarations }
    function EchoString(Value: string): string;
    function ReverseString(Value: string): string;
    function waPedidoEntrega(PedidoVenda, idpessoa: integer; empresa: integer;
      situacao: string): String;
    function waOS(os, idpessoa: integer; empresa: integer): String;
    function waMensagem(texto: string; celular: string;
      empresa: integer): String;
    function EnviaProdutos(empresa: integer): String;
    procedure AvisaPedido;
    function waPedidoWeb(PedidoVenda, idpessoa, empresa: integer;
      situacao: string): String;

    function waArquivo(texto, celular: string; empresa: integer;
      caminhoarquivo: string): String;
  end;
{$METHODINFO OFF}

implementation

uses System.StrUtils, frmprincipalDS, u_principal, uBotDao;

function TFuncoes.EchoString(Value: string): string;
begin
  Result := Value;
end;

function TFuncoes.ReverseString(Value: string): string;
begin
  Result := System.StrUtils.ReverseString(Value);
end;

procedure TFuncoes.AvisaPedido;
begin
  FrmServidor.btnBaixarPedidos.click;
  FrmServidor.btnReceberPedidos.click;
end;

function TFuncoes.waPedidoEntrega(PedidoVenda: integer; idpessoa: integer;
  empresa: integer; situacao: string): String;
var
  Query: TFDQuery;
  mensagem: TStringList;
  link, celular, enviado: string;
begin

  mensagem := TStringList.Create;

  Query := TFDQuery.Create(self);
  Query.connection := FrmServidor.UP;

  Query.sql.Text := 'select * from tb_empresa where emp_id = ' +
    inttostr(empresa);
  Query.Open;
  mensagem.Add('*' + Query.FieldByName('EMP_FANTASIA').AsString + '*');
  mensagem.Add('');

  Query.close;
  Query.sql.Text := 'select * from TB_MESA_CONF where MSC_EMPRESA = ' +
    inttostr(empresa);
  Query.Open;

  if situacao <> '' then
  begin
    if UPPERcase(situacao) = 'PRONTO' then
    begin
      if FrmServidor.MSGPRONTO = '' then
        mensagem.Add('Seu pedido já esta *PRONTO*! Logo enviaremos para você!')
      else
        mensagem.Add(FrmServidor.MSGPRONTO);

      mensagem.Add('');
    end;

    if (Query.FieldByName('MSC_WHATSAPP_CLIENTE').AsString = 'S') and
      (UPPERcase(situacao) = 'ENTREGANDO') then
    begin
      if FrmServidor.MSGENTREGAR = '' then
        mensagem.Add
          ('Seu pedido já saiu para *ENTREGAR* e logo chegará até você!')
      ELSE
        mensagem.Add(FrmServidor.MSGENTREGAR);

      mensagem.Add('');
    end;

    if UPPERcase(situacao) = 'ENTREGUE' then
    begin
      if FrmServidor.MSGENTREGUE = '' then
        mensagem.Add('Seu pedido já foi *ENTREGUE*!')
      ELSE
        mensagem.Add(FrmServidor.MSGENTREGUE);

      mensagem.Add('');
    end;

    if UPPERcase(situacao) = 'FINALIZADO' then
    begin

      if FrmServidor.MSGFINALIZADO = '' then
        mensagem.Add
          ('Agradecemos a preferência e a confiança. Obrigado por comprar com a gente!')
      else
        mensagem.Add(FrmServidor.MSGFINALIZADO);

      mensagem.Add('');
    end;

  end;

  if (Query.FieldByName('MSC_WHATSAPP_ENTREGADOR').AsString = 'S') and
    (UPPERcase(situacao) = 'ENTREGAR') then
  begin

    Query.close;
    Query.sql.Text :=
      'select * from tb_pedido_venda inner join tb_pessoa ON pes_id = pev_cliente left join tb_cidade on CID_ID = PES_CIDADE where PEV_ID = '
      + inttostr(PedidoVenda) + ' and pev_empresa = ' + inttostr(empresa);
    Query.Open;

    // mensagem.Add('PEDIDO: *' + Query.FieldByName('PEV_ID').AsString + '* - ' +
    // Query.FieldByName('PEV_DT_EMISSAO').AsString);

    mensagem.Add('DATA DO PEDIDO: *' + Query.FieldByName('PEV_DT_EMISSAO')
      .AsString + '*');

    mensagem.Add('');

    mensagem.Add('Nome: *' + Query.FieldByName('PES_RSOCIAL_NOME').AsString +
      ' / ' + Query.FieldByName('PES_FANTASIA_APELIDO').AsString + '*');

    mensagem.Add('Endereco: ' + Query.FieldByName('PES_ENDERECO').AsString +
      ', ' + Query.FieldByName('PES_NUMERO').AsString);
    mensagem.Add('Bairro ' + Query.FieldByName('PES_BAIRRO').AsString);
    mensagem.Add('Complemento: ' + Query.FieldByName('PES_COMPLEMENTO')
      .AsString);
    mensagem.Add('Cidade: ' + Query.FieldByName('CID_NOME').AsString);
    if Query.FieldByName('PES_REFERENCIA').AsString <> '' then
      mensagem.Add('Referência: ' + Query.FieldByName('PES_REFERENCIA')
        .AsString);

    if Query.FieldByName('PES_TELEFONE').AsString <> '' then
      mensagem.Add('Telefone: ' + Query.FieldByName('PES_TELEFONE').AsString);

    if Query.FieldByName('PES_CELULAR').AsString <> '' then
      mensagem.Add('Celular: ' + Query.FieldByName('PES_CELULAR').AsString);
    mensagem.Add('');

    if Query.FieldByName('PEV_OBSERVACAO').AsString <> '' then
      mensagem.Add('Obs: ' + Query.FieldByName('PEV_OBSERVACAO').AsString);

    mensagem.Add('');

    mensagem.Add('TOTAL DO PEDIDO: *' + FormatFloat('0.00',
      Query.FieldByName('PEV_VALOR_TOTAL').Value) + '*');
    mensagem.Add('');

    mensagem.Add('Produtos: ');

    Query.close;
    Query.sql.Text :=
      'select * from tb_pedido_venda_item where PEVI_PEDIDO_VENDA = ' +
      inttostr(PedidoVenda) + ' and pevi_empresa = ' + inttostr(empresa);
    Query.Open;

    Query.First;

    while not Query.Eof do
    begin
      mensagem.Add(Query.FieldByName('PEVI_QUANTIDADE').AsString + ' X ' +
        Query.FieldByName('PEVI_DESCRICAO').AsString + ' VALOR: ' +
        FormatFloat('0.00', Query.FieldByName('PEVI_VALOR_TOTAL').Value));
      Query.Next;
    end;

  end;

  if FrmServidor.MSGOBS <> '' then
  begin
    mensagem.Add('Observações: ' + FrmServidor.MSGOBS);
  end;

  Query.close;
  Query.sql.Text := 'select * from tb_pessoa  where PES_id = ' +
    inttostr(idpessoa);
  Query.Open;

  if Trim(Query.FieldByName('PES_CELULAR').AsString) <> '' then
  begin
    if FrmServidor.Panel1.Caption = 'OFFLINE' then
    begin
      Result := 'Servidor WhatsUP desconectado!';
      exit
    end;

    if not FrmScravUP.Inject1.Auth then
      Result := 'Conecte no WhastUP Primeiro!'
    else
    begin
      celular := Query.FieldByName('PES_CELULAR').AsString;

      FrmScravUP.Inject1.send(Query.FieldByName('PES_CELULAR').AsString,
        mensagem.Text);

      enviado := 'Celular enviado: ' + celular;

      if (length(celular) = 10) and (copy(celular, 3, 1) <> '9') then
      begin
        celular := copy(celular, 1, 2) + '9' + copy(celular, 3, 8);

        if celular <> Query.FieldByName('PES_CELULAR').AsString then
          FrmScravUP.Inject1.send(celular, mensagem.Text);

        enviado := enviado + #13 + 'Celular enviado: ' + celular;
      end;

      // FrmScravUP.gestor.OnInteracao := FrmScravUP.GestorInteracao;

      if copy(celular, 3, 1) = '9' then
      begin
        celular := copy(celular, 1, 2) + copy(celular, 4, 8);
        if celular <> Query.FieldByName('PES_CELULAR').AsString then
          FrmScravUP.Inject1.send(celular, mensagem.Text);

        enviado := enviado + #13 + 'Celular enviado: ' + celular;
      end;

      mensagem.Add(enviado);

      Result := '0';

    end;
  end
  else
  begin

    mensagem.Add('Pessoa ' + Query.FieldByName('PES_ID').AsString + '-' +
      Query.FieldByName('PES_RSOCIAL_NOME').AsString +
      ' não tem celular cadastrado pra envio da Mensagem.');

    Result := 'Pessoa ' + Query.FieldByName('PES_ID').AsString + '-' +
      Query.FieldByName('PES_RSOCIAL_NOME').AsString +
      ' não tem celular cadastrado pra envio da Mensagem.';
  end;

  FrmServidor.Log.Lines.Add(mensagem.Text);
  Query.Destroy;
  Query := nil;
  mensagem.Destroy;
  mensagem := nil;

end;

function TFuncoes.waOS(os: integer; idpessoa: integer;
  empresa: integer): String;
var
  Query, OBS : TFDQuery;
  mensagem: TStringList;
  link, celular, enviado: string;
begin

  mensagem := TStringList.Create;

  OBS := TFDQuery.Create(self);
  OBS.connection := FrmServidor.UP;




  Query := TFDQuery.Create(self);
  Query.connection := FrmServidor.UP;
  Query.sql.Text := 'select * from tb_empresa where emp_id = ' +
    inttostr(empresa);
  Query.Open;

  mensagem.Add('*' + Query.FieldByName('EMP_FANTASIA').AsString + '*');
  mensagem.Add('');

  Query.close;
  Query.sql.Text :=
    'select * from tb_ordem_servico inner join tb_pessoa ON pes_id = OS_cliente left join tb_cidade on CID_ID = PES_CIDADE LEFT JOIN TB_SITUACAO ON SIT_ID = OS_SITUACAO where os_id = '
    + inttostr(os) + ' and os_empresa = ' + inttostr(empresa);
  Query.Open;

  mensagem.Add('OS: *' + Query.FieldByName('OS_ID').AsString + '* - ' +
    Query.FieldByName('OS_DT_EMISSAO').AsString);

  mensagem.Add('Sua OS está com seguinte status: *' +
    Query.FieldByName('SIT_DESCRICAO').AsString + '*');

  if  trim(Query.FieldByName('SIT_OBSERVACAO').AsString) <> '' then
  mensagem.Add(Query.FieldByName('SIT_OBSERVACAO').AsString);


  mensagem.Add('');

  OBS.close;
  OBS.sql.Text :=
    'select first 1 * from tb_ordem_servico_sit where OSS_ORDEM_SERVICO = '
    + inttostr(os) + ' and OSS_SITUACAO = ' + Query.FieldByName('SIT_ID').AsString + ' and OSS_EMPRESA = ' + inttostr(empresa) + ' order by OSS_SEQUENCIA DESC ';
  OBS.Open;

  if trim(OBS.FieldByName('OSS_OBSERVACAO').AsString) <> '' then
  mensagem.Add(OBS.FieldByName('OSS_OBSERVACAO').AsString);

  OBS.Close;

  mensagem.Add('');

  mensagem.Add('Nome: *' + Query.FieldByName('PES_RSOCIAL_NOME').AsString +
    ' / ' + Query.FieldByName('PES_FANTASIA_APELIDO').AsString + '*');

  if Query.FieldByName('OS_VALOR_PRODUTOS').Value > 0 then
    mensagem.Add('TOTAL PRODUTOS: ' + FormatFloat('0.00',
      Query.FieldByName('OS_VALOR_PRODUTOS').Value));
  mensagem.Add('');

  if Query.FieldByName('OS_VALOR_SERVICO').Value > 0 then
    mensagem.Add('TOTAL SERVIÇOS: ' + FormatFloat('0.00',
      Query.FieldByName('OS_VALOR_SERVICO').Value));
  mensagem.Add('');

  mensagem.Add('TOTAL DA OS: *' + FormatFloat('0.00',
    Query.FieldByName('OS_VALOR_TOTAL').Value) + '*');
  mensagem.Add('');

  mensagem.Add('Produtos: ');

  Query.close;
  Query.sql.Text :=
    'select * from tb_ordem_servico_item where OSI_ORDEM_SERVICO = ' +
    inttostr(os) + ' and osi_empresa = ' + inttostr(empresa);
  Query.Open;

  Query.First;

  while not Query.Eof do
  begin
    mensagem.Add(Query.FieldByName('OSI_QUANTIDADE').AsString + ' X ' +
      Query.FieldByName('OSI_DESCRICAO').AsString + ' VALOR: ' +
      FormatFloat('0.00', Query.FieldByName('OSI_VALOR_TOTAL').Value));
    Query.Next;
  end;

  Query.close;
  Query.sql.Text := 'select * from tb_pessoa  where PES_id = ' +
    inttostr(idpessoa);
  Query.Open;

  if Trim(Query.FieldByName('PES_CELULAR').AsString) <> '' then
  begin
    if FrmServidor.Panel1.Caption = 'OFFLINE' then
    begin
      Result := 'Servidor WhatsUP desconectado!';
      exit
    end;

    if not FrmScravUP.Inject1.Auth then
      Result := 'Conecte no WhastUP Primeiro!'
    else
    begin

      celular := Query.FieldByName('PES_CELULAR').AsString;

      FrmScravUP.Inject1.send(Query.FieldByName('PES_CELULAR').AsString,
        mensagem.Text);

      enviado := 'Celular enviado: ' + celular;

      if (length(celular) = 10) and (copy(celular, 3, 1) <> '9') then
      begin
        celular := copy(celular, 1, 2) + '9' + copy(celular, 3, 8);

        if celular <> Query.FieldByName('PES_CELULAR').AsString then
          FrmScravUP.Inject1.send(celular, mensagem.Text);

        enviado := enviado + #13 + 'Celular enviado: ' + celular;
      end;

      // FrmScravUP.gestor.OnInteracao := FrmScravUP.GestorInteracao;

      if copy(celular, 3, 1) = '9' then
      begin
        celular := copy(celular, 1, 2) + copy(celular, 4, 8);
        if celular <> Query.FieldByName('PES_CELULAR').AsString then
          FrmScravUP.Inject1.send(celular, mensagem.Text);

        enviado := enviado + #13 + 'Celular enviado: ' + celular;
      end;

      mensagem.Add(enviado);

    end;
  end
  else
    Result := 'Pessoa ' + Query.FieldByName('PES_ID').AsString + '-' +
      Query.FieldByName('PES_RSOCIAL_NOME').AsString +
      ' não tem celular cadastrado pra envio da Mensagem.';

  FrmServidor.Log.Lines.Add(mensagem.Text);

  Query.Destroy;
  Query := nil;

  OBS.Destroy;
  OBS := nil;

  mensagem.Destroy;
  mensagem := nil;

end;

function TFuncoes.waMensagem(texto: string; celular: string;
  empresa: integer): String;
var
  mensagem: TStringList;
  link, celular1, enviado: string;
  Query: TFDQuery;
begin

  if FrmServidor.Panel1.Caption = 'OFFLINE' then
  begin
    FrmServidor.Bitbtn1.click;
  end;

  mensagem := TStringList.Create;

  mensagem.Add('*WhatsUP*');
  mensagem.Add('');

  Query := TFDQuery.Create(self);
  Query.connection := FrmServidor.UP;
  Query.sql.Text := 'select * from tb_empresa where emp_id = ' +
    inttostr(empresa);
  Query.Open;

  mensagem.Add('*' + Query.FieldByName('EMP_FANTASIA').AsString + '*');
  mensagem.Add('');

  mensagem.Add(texto);

  if celular <> '' then
  begin
    if FrmServidor.Panel1.Caption = 'OFFLINE' then
    begin
      Result := 'Servidor WhatsUP desconectado!';
      exit
    end;

    if not FrmScravUP.Inject1.Auth then
      Result := 'Conecte no WhastUP Primeiro!'
    else
    begin
      // FrmScravUP.gestor.OnInteracao := nil;

      celular1 := celular;

      FrmScravUP.Inject1.send(celular, mensagem.Text);
      enviado := 'Celular enviado: ' + celular;

      if (length(celular) = 10) and (copy(celular, 3, 1) <> '9') then
      begin
        celular := copy(celular, 1, 2) + '9' + copy(celular, 3, 8);

        if celular <> celular1 then
          FrmScravUP.Inject1.send(celular, mensagem.Text);
        enviado := enviado + #13 + 'Celular enviado: ' + celular;
      end;

      // FrmScravUP.gestor.OnInteracao := FrmScravUP.GestorInteracao;

      if copy(celular, 3, 1) = '9' then
      begin
        celular := copy(celular, 1, 2) + copy(celular, 4, 8);
        if celular <> celular1 then
          FrmScravUP.Inject1.send(celular, mensagem.Text);

        enviado := enviado + #13 + 'Celular enviado: ' + celular;
      end;

      Result := '0';

    end;
  end
  else
    Result := 'Celular: ' + celular + ' inválido';

  FrmServidor.Log.Lines.Add(mensagem.Text + #13 + enviado);

  mensagem.Destroy;
  mensagem := nil;

end;

function TFuncoes.waArquivo(texto: string; celular: string; empresa: integer;
  caminhoarquivo: string): String;
var
  mensagem: TStringList;
  link, celular1, enviado: string;
  Query: TFDQuery;
begin

  if FrmServidor.Panel1.Caption = 'OFFLINE' then
  begin
    FrmServidor.Bitbtn1.click;
  end;

  mensagem := TStringList.Create;

  mensagem.Add('*WhatsUP*');
  mensagem.Add('');

  Query := TFDQuery.Create(self);
  Query.connection := FrmServidor.UP;
  Query.sql.Text := 'select * from tb_empresa where emp_id = ' +
    inttostr(empresa);
  Query.Open;

  mensagem.Add('*' + Query.FieldByName('EMP_FANTASIA').AsString + '*');
  mensagem.Add('');

  mensagem.Add(texto);

  if celular <> '' then
  begin
    if FrmServidor.Panel1.Caption = 'OFFLINE' then
    begin
      Result := 'Servidor WhatsUP desconectado!';
      exit
    end;

    if not FrmScravUP.Inject1.Auth then
      Result := 'Conecte no WhastUP Primeiro!'
    else
    begin
      // FrmScravUP.gestor.OnInteracao := nil;

      celular1 := celular;

      FrmScravUP.Inject1.SendFile(celular, caminhoarquivo, mensagem.Text);
      enviado := 'Celular enviado: ' + celular;

      if (length(celular) = 10) and (copy(celular, 3, 1) <> '9') then
      begin
        celular := copy(celular, 1, 2) + '9' + copy(celular, 3, 8);

        if celular <> celular1 then
          FrmScravUP.Inject1.SendFile(celular, caminhoarquivo, mensagem.Text);
        enviado := enviado + #13 + 'Celular enviado: ' + celular;
      end;

      // FrmScravUP.gestor.OnInteracao := FrmScravUP.GestorInteracao;

      if copy(celular, 3, 1) = '9' then
      begin
        celular := copy(celular, 1, 2) + copy(celular, 4, 8);
        if celular <> celular1 then
          FrmScravUP.Inject1.SendFile(celular, caminhoarquivo, mensagem.Text);

        enviado := enviado + #13 + 'Celular enviado: ' + celular;
      end;

      Result := '0';

    end;
  end
  else
    Result := 'Celular: ' + celular + ' inválido';

  FrmServidor.Log.Lines.Add(mensagem.Text + #13 + enviado);

  mensagem.Destroy;
  mensagem := nil;

end;

function TFuncoes.EnviaProdutos(empresa: integer): String;
var
  Query: TFDQuery;
  SR: TSearchRec;
  Origem, Destino: PWideChar;
  FileList: TStringList;
  cnpj: string;
  Imagem: TImage;
begin
  Imagem := TImage.Create(self);
  FileList := TStringList.Create();

  Query := TFDQuery.Create(self);
  Query.connection := FrmServidor.UP;

  Query.sql.Text := 'select * from tb_empresa where emp_id  = ' +
    inttostr(empresa);
  Query.Open;

  cnpj := Query.FieldByName('EMP_CNPJ').Value;

  Query.close;
  Query.sql.Text :=
    'select * from tb_produto where prd_foto is not null and  prd_empresa = ' +
    inttostr(empresa);
  Query.Open;

  Origem := '';
  Destino := '';
  Query.First;

  Try
    If FrmServidor.FTP.Connected Then
    Begin
      FrmServidor.FTP.ChangeDir('/fotos/');
      FrmServidor.FTP.List(FileList, cnpj, true);
      if FileList.Count > 0 then
      begin
        FrmServidor.FTP.ChangeDir('/fotos/' + cnpj + '/');
      end
      else
      begin
        FrmServidor.FTP.MakeDir('/fotos/' + cnpj + '/');
        FrmServidor.FTP.ChangeDir('/fotos/' + cnpj + '/');
      end;

      while not Query.Eof do
      begin
        FrmServidor.Log.Lines.Add('Enviando ... produto: ' +
          Query.FieldByName('PRD_ID').AsString + ' - ' +
          Query.FieldByName('PRD_NOME').AsString);

        Imagem.Picture.Assign(TGraphicField(Query.FieldByName('PRD_FOTO')));
        Imagem.Picture.SaveToFile(Query.FieldByName('PRD_ID').AsString
          + '.jpg');

        Origem := PChar(Query.FieldByName('PRD_ID').AsString + '.jpg');
        Destino := PChar('fotos' + '\' + cnpj + '\' +
          Query.FieldByName('PRD_ID').AsString + '.jpg');
        FrmServidor.FTP.Put(Origem, Destino);

        FrmServidor.Log.Lines.Add('Produto: ' + Query.FieldByName('PRD_ID')
          .AsString + ' - ' + Query.FieldByName('PRD_NOME').AsString +
          'enviado com sucesso.');

        Query.Next;

      end;

    end;

  Except
    On E: Exception do
    Begin
      Destino := PChar('fotos' + '\' + cnpj + '\' + Query.FieldByName('PRD_ID')
        .AsString + '.jpg');
      FrmServidor.Log.Lines.Add(TimeToStr(Now) + ' - ' + ' Falha no Envio '
        + Destino);

    End;
  End;

end;

function TFuncoes.waPedidoWeb(PedidoVenda: integer; idpessoa: integer;
  empresa: integer; situacao: string): String;
var
  Query: TFDQuery;
  mensagem: TStringList;
  link, celular: string;
begin

  mensagem := TStringList.Create;
  Query := TFDQuery.Create(self);
  Query.connection := BotDao.CN;
  Query.Transaction := BotDao.TR;

  Query.sql.Text := 'select * from tb_empresa where emp_id = ' +
    inttostr(empresa);
  Query.Open;
  mensagem.Add('*' + Query.FieldByName('EMP_FANTASIA').AsString + '*');
  mensagem.Add('');

  Query.close;
  Query.sql.Text := 'select * from TB_MESA_CONF where MSC_EMPRESA = ' +
    inttostr(empresa);
  Query.Open;

  if FrmServidor.MSGENTREGUE = '' then
    mensagem.Add('Seu pedido já foi *ENTREGUE*!')
  ELSE
    mensagem.Add(FrmServidor.MSGENTREGUE);

  mensagem.Add('');

  Query.close;
  Query.sql.Text :=
    'select * from tb_pedido_venda inner join tb_pessoa ON pes_id = pev_cliente left join tb_cidade on CID_ID = PES_CIDADE where PEV_ID = '
    + inttostr(PedidoVenda) + ' and pev_empresa = ' + inttostr(empresa);
  Query.Open;

  // mensagem.Add('PEDIDO: *' + Query.FieldByName('PEV_ID').AsString + '* - ' +
  // Query.FieldByName('PEV_DT_EMISSAO').AsString);

  mensagem.Add('DATA DO PEDIDO: *' + Query.FieldByName('PEV_DT_EMISSAO')
    .AsString + '*');

  mensagem.Add('');

  mensagem.Add('Nome: *' + Query.FieldByName('PES_RSOCIAL_NOME').AsString +
    ' / ' + Query.FieldByName('PES_FANTASIA_APELIDO').AsString + '*');

  mensagem.Add('Endereco: ' + Query.FieldByName('PES_ENDERECO').AsString + ', '
    + Query.FieldByName('PES_NUMERO').AsString);
  mensagem.Add('Bairro ' + Query.FieldByName('PES_BAIRRO').AsString);
  mensagem.Add('Complemento: ' + Query.FieldByName('PES_COMPLEMENTO').AsString);
  mensagem.Add('Cidade: ' + Query.FieldByName('CID_NOME').AsString);
  if Query.FieldByName('PES_REFERENCIA').AsString <> '' then
    mensagem.Add('Referência: ' + Query.FieldByName('PES_REFERENCIA').AsString);

  if Query.FieldByName('PES_TELEFONE').AsString <> '' then
    mensagem.Add('Telefone: ' + Query.FieldByName('PES_TELEFONE').AsString);

  if Query.FieldByName('PES_CELULAR').AsString <> '' then
    mensagem.Add('Celular: ' + Query.FieldByName('PES_CELULAR').AsString);
  mensagem.Add('');

  if Query.FieldByName('PEV_OBSERVACAO').AsString <> '' then
    mensagem.Add('Obs: ' + Query.FieldByName('PEV_OBSERVACAO').AsString);

  mensagem.Add('');

  mensagem.Add('TOTAL DO PEDIDO: *' + FormatFloat('0.00',
    Query.FieldByName('PEV_VALOR_TOTAL').Value) + '*');
  mensagem.Add('');

  mensagem.Add('Produtos: ');

  Query.close;
  Query.sql.Text :=
    'select * from tb_pedido_venda_item where PEVI_PEDIDO_VENDA = ' +
    inttostr(PedidoVenda) + ' and pevi_empresa = ' + inttostr(empresa);
  Query.Open;

  Query.First;

  while not Query.Eof do
  begin
    mensagem.Add(Query.FieldByName('PEVI_QUANTIDADE').AsString + ' X ' +
      Query.FieldByName('PEVI_DESCRICAO').AsString + ' VALOR: ' +
      FormatFloat('0.00', Query.FieldByName('PEVI_VALOR_TOTAL').Value));
    Query.Next;
  end;

  Query.close;
  Query.sql.Text := 'select * from tb_pessoa  where PES_id = ' +
    inttostr(idpessoa);
  Query.Open;

  celular := Trim(Query.FieldByName('PES_CELULAR').AsString);
  celular := GetStrNumber(celular);

  if FrmServidor.MSGOBS <> '' then
  begin
    mensagem.Add('Observações: ' + FrmServidor.MSGOBS);
  end;

  if celular <> '' then
  begin
    if FrmServidor.Panel1.Caption = 'OFFLINE' then
    begin
      Result := 'Servidor WhatsUP desconectado!';
      exit
    end;

    if not FrmScravUP.Inject1.Auth then
      Result := 'Conecte no WhastUP Primeiro!'
    else
    begin
      FrmScravUP.Inject1.send(celular, mensagem.Text);
      Result := '0';
      mensagem.Add('Celular enviado: ' + celular);

      if copy(celular, 3, 1) = '9' then
      begin
        celular := copy(celular, 1, 2) + copy(celular, 4, 8);

        FrmScravUP.Inject1.send(celular, mensagem.Text);
        Result := '0';
        mensagem.Add('Celular enviado: ' + celular);
      end;

    end;
  end
  else
  begin

    mensagem.Add('Pessoa ' + Query.FieldByName('PES_ID').AsString + '-' +
      Query.FieldByName('PES_RSOCIAL_NOME').AsString +
      ' não tem celular cadastrado pra envio da Mensagem.');

    Result := 'Pessoa ' + Query.FieldByName('PES_ID').AsString + '-' +
      Query.FieldByName('PES_RSOCIAL_NOME').AsString +
      ' não tem celular cadastrado pra envio da Mensagem.';
  end;

  FrmServidor.Log.Lines.Add(mensagem.Text);
  Query.Destroy;
  Query := nil;
  mensagem.Destroy;
  mensagem := nil;

end;

function TFuncoes.GetStrNumber(const S: string): string;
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
