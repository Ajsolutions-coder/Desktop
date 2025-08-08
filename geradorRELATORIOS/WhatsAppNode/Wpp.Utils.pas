unit Wpp.Utils;

interface

uses
  System.RegularExpressions, System.AnsiStrings, FireDAC.Comp.Client,
  System.SysUtils, uDmBase, UClassGlobal;

type
  WppEnumUtilities = class
    public
      class function EnumeradoToStr(const t: variant; const AString: array of string; const AEnumerados: array of variant): variant; static;
  end;

  WppGenericUtilities = class
    private
      class function PrepararTelefone(aTelefone: string): string; static;
      class function LimparTelefone(aTelefone: string): string; static;
    public
      class function FormatarTelefone(aTelefone: string): string; static;

      class function ObterTelefoneEntregador(aPessoa: Integer): string; static;
  end;

  WppMessageUtilities = class
    public
      class function RetornaMensagemEntregador(aPedido: Integer): string; static;
      class function RetornarMensagemPedido(aPedido: Integer): string; static;
      class function RetornarMensagemOrdemServico(aOrdemServico: Integer): string;
  end;

implementation

{ WppEnumUtilities }

class function WppEnumUtilities.EnumeradoToStr(const t: variant; const AString: array of string; const AEnumerados: array of variant): variant;
var
  i: Integer;
begin
  Result := '';
  for i := Low(AEnumerados) to High(AEnumerados) do
    if t = AEnumerados[i] then
      Result := AString[i];
end;

{ WppGenericUtilities }

class function WppGenericUtilities.FormatarTelefone(aTelefone: string): string;
var
  LTelefonePreparado: string;
begin
  LTelefonePreparado := PrepararTelefone(aTelefone);
  LTelefonePreparado := LimparTelefone(LTelefonePreparado);

  Result := LTelefonePreparado + '@c.us';
end;

class function WppGenericUtilities.LimparTelefone(aTelefone: string): string;
var
  i: Integer;
  telefoneLimpo: string;
begin
  telefoneLimpo := '';
  // Remove todos os caracteres não numéricos
  for i := 1 to Length(aTelefone) do
  begin
    if aTelefone[i] in ['0'..'9'] then
    begin
      telefoneLimpo := telefoneLimpo + aTelefone[i];
    end;
  end;
  // Verifica se o telefone tem código do país (55)
  if Copy(telefoneLimpo, 1, 2) = '55' then
  begin
    // Remove o código do país
    telefoneLimpo := Copy(telefoneLimpo, 3, Length(telefoneLimpo) - 2);
  end;
  // Verifica se o telefone tem um '9' inicial e remove
  // Assumimos que o telefone deve ter 11 dígitos sem o código do país
  if (Length(telefoneLimpo) = 11) and (telefoneLimpo[3] = '9') then
  begin
    telefoneLimpo := Copy(telefoneLimpo, 1, 2) + Copy(telefoneLimpo, 4, Length(telefoneLimpo) - 3);
  end;
  // Retorna o telefone limpo e formatado
  Result := telefoneLimpo;
end;

class function WppGenericUtilities.ObterTelefoneEntregador(aPessoa: Integer): string;
var
  LQry: TFDQuery;
begin
  Result := ''; // Fallback
  LQry := TFDQuery.Create( nil );
  LQry.Connection := DmBase.fdconBase;
  try
    LQry.SQL.Text :=
      'SELECT                ' +
      '    pes_celular       ' +
      'FROM                  ' +
      '    TB_PESSOA         ' +
      'WHERE                 ' +
      '    pes_id = :aPessoa ';
    LQry.ParamByName('aPessoa').AsInteger := aPessoa;
    LQry.Open;

    if not LQry.IsEmpty then
      Result := LQry.FieldByName('pes_celular').AsString;
  finally
    FreeAndNil(LQry);
  end;
end;

class function WppGenericUtilities.PrepararTelefone(aTelefone: string): string;
var
  regex: TRegEx;
  match: TMatch;
begin
  // Remove caracteres especiais do telefone
  regex := TRegEx.Create('[^\d]');
  aTelefone := regex.Replace(aTelefone, '');

  // Verifica se o telefone tem 11 dígitos e se o terceiro dígito é 9
  if (Length(aTelefone) = 11) and (aTelefone[3] = '9') then
    Delete(aTelefone, 3, 1); // Remove o primeiro dígito após o DDD

  // Verifica se o telefone tem 10 dígitos
  if Length(aTelefone) = 10 then
    Result := aTelefone
  else
    Result := ''; // Retorna uma string vazia se o telefone não tiver 10 dígitos após a remoção

  // Retorna o telefone formatado
  Result := Format('%s', [aTelefone]);
end;

{ WppMessageUtilities }

class function WppMessageUtilities.RetornaMensagemEntregador(aPedido: Integer): string;
var
  LQryPedido, LQryItem, LQryCompl, LQrySab: TFDQuery;
  msgItens: String;
  procedure ConfigurarQrys;
  begin
    LQryPedido  := TFDQuery.Create( nil );
    LQryItem    := TFDQuery.Create( nil );
    LQryCompl   := TFDQuery.Create( nil );
    LQrySab     := TFDQuery.Create( nil );

    LQryPedido.Connection := DmBase.fdconBase;
    LQryItem.Connection   := DmBase.fdconBase;
    LQryCompl.Connection  := DmBase.fdconBase;
    LQrySab.Connection    := DmBase.fdconBase;
  end;

  procedure ObterPedido(aPedido: Integer);
  begin
    LQryPedido.SQL.Text :=
      'SELECT                            ' +
      '    p.pev_id,                     ' +
      '    pes.pes_rsocial_nome,         ' +
      '    pes.pes_telefone,             ' +
      '    pes.pes_celular,              ' +
      '    p.pev_valor_total,            ' +
      '    p.pev_dt_lancamento,          ' +
      '    p.pev_observacao,             ' +
      '    p.PEV_TROCO_APP,              ' +
      '    pes.pes_endereco,             ' +
      '    pes.pes_numero,               ' +
      '    pes.pes_bairro,               ' +
      '    pes.pes_COMPLEMENTO,          ' +
      '    pes.pes_referencia,           ' +
      '    esp.esp_descricao             ' +
      'FROM                              ' +
      '    tb_pedido_venda p             ' +
      'INNER JOIN                        ' +
      '    tb_pessoa pes                 ' +
      '    ON pes.pes_id = p.pev_cliente ' +
      'left JOIN                         ' +
      '    tb_especie_moeda esp          ' +
      '    ON esp.esp_id = p.PEV_TIPO_PAGTO_CAIXA ' +
      'WHERE                             ' +
      '    p.pev_id = :aIdPedido         ' +
      '    and p.pev_empresa = :Empresa;     ';
    LQryPedido.ParamByName('aIdPedido').AsInteger := aPedido;
    LQryPedido.ParamByName('Empresa').AsInteger := TGlobal.GetInstance.EmpId;
    LQryPedido.Open;

    LQryPedido.First;
  end;

procedure ObterItens(aPedido: Integer);
  begin
    LQryItem.SQL.Text :=
      'SELECT                                                                       ' +
      '    pevi.pevi_descricao,                                                     ' +
      '    pevi.pevi_quantidade,                                                    ' +
      '    pevi.pevi_sequencia,                                                     ' +
      '    pevi.pevi_observacao,                                                    ' +
      '    SUM(pevi.pevi_quantidade * pevi.pevi_valor_unitario) AS pevi_valor_total ' +
      'FROM                                                                         ' +
      '    tb_pedido_venda_item pevi                                                ' +
      'WHERE                                                                        ' +
      '    pevi.pevi_pedido_venda = :aIdPedido                                      ' +
      'AND                                                                          ' +
      '    pevi.pevi_empresa = :aEmpresa                                            ' +
      'GROUP BY                                                                     ' +
      '    pevi.pevi_descricao,                                                     ' +
      '    pevi.pevi_quantidade,                                                    ' +
      '    pevi.pevi_observacao,                                                    ' +
      '    pevi.pevi_sequencia;                                                     ';
    LQryItem.ParamByName('aIdPedido').AsInteger := aPedido;
    LQryItem.ParamByName('aEmpresa').AsInteger := TGlobal.GetInstance.EmpId;
    LQryItem.Open;
    LQryItem.First;
  end;

    procedure ObterComplementos(aPedido, aSequencia: Integer);
  begin
    LQryCompl.SQL.Text :=
      'SELECT                                ' +
      '    c.com_descricao,                  ' +
      '    pc.pevc_valor,                    ' +
      '    pc.pevc_quantidade                ' +
      'FROM                                  ' +
      '    tb_pedido_venda_item_comp pc      ' +
      'INNER JOIN                            ' +
      '    tb_complemento c                  ' +
      '    ON c.com_id = pc.pevc_complemento ' +
      'WHERE                                 ' +
      '    pc.pevc_pedido_venda = :aIdPedido ' +
      'AND                                   ' +
      '    pc.pevc_item = :aSequencia        ' +
      'AND                                   ' +
      '    pc.pevc_empresa = :aEmpresa       ';
    LQryCompl.ParamByName('aIdPedido').AsInteger := aPedido;
    LQryCompl.ParamByName('aSequencia').AsInteger := aSequencia;
    LQryCompl.ParamByName('aEmpresa').AsInteger := TGlobal.GetInstance.EmpId;
    LQryCompl.Open;
    LQryCompl.First;
  end;

  procedure ObterSabores(aPedido, aSequencia: Integer);
  begin
    LQrySab.SQL.Text :=
      'SELECT                                 ' +
      '    s.sab_descricao,                   ' +
      '    ps.pvsb_valor                      ' +
      'FROM                                   ' +
      '    tb_pedido_venda_item_sabor ps      ' +
      'INNER JOIN                             ' +
      '    tb_sabor s                         ' +
      '    ON s.sab_id = ps.pvsb_sabor        ' +
      'WHERE                                  ' +
      '    ps.pvsb_pedido_venda = :aIdPedido  ' +
      'AND                                    ' +
      '    ps.pvsb_item = :aSequencia         ' +
      'AND                                    ' +
      '    ps.pvsb_empresa = :aEmpresa        ';
    LQrySab.ParamByName('aIdPedido').AsInteger := aPedido;
    LQrySab.ParamByName('aSequencia').AsInteger := aSequencia;
    LQrySab.ParamByName('aEmpresa').AsInteger := TGlobal.GetInstance.EmpId;
    LQrySab.Open;
    LQrySab.First;
  end;


begin
  ConfigurarQrys;
  try
    ObterPedido(aPedido);
    ObterItens(aPedido);

    Result :=
      '🛵 *Novo Pedido para Entrega!* 🍕🥤' + sLineBreak +
      '------------------------------------' + sLineBreak +
      '*Número do Pedido:* ' + LQryPedido.FieldByName('pev_id').AsString + sLineBreak +
      '*Cliente:* ' + LQryPedido.FieldByName('pes_rsocial_nome').AsString + sLineBreak +
      '*Telefone:* ' + LQryPedido.FieldByName('pes_celular').AsString + ' - ' + LQryPedido.FieldByName('pes_telefone').AsString + sLineBreak +
      '*Valor Total:* R$ ' + FormatFloat('#,##0.00', LQryPedido.FieldByName('pev_valor_total').AsFloat) + sLineBreak +
      '*Data e Hora do Pedido:* ' + FormatDateTime('dd/mm/yyyy hh:nn', LQryPedido.FieldByName('pev_dt_lancamento').AsDateTime) + sLineBreak +
      iif( LQryPedido.FieldByName('pev_observacao').AsString <> '', '*Observação do Pedido:* ' + LQryPedido.FieldByName('pev_observacao').AsString + sLineBreak , '') +
      iif(LQryPedido.FieldByName('PEV_TROCO_APP').AsFloat > 0 , '*Troco Para::* ' + FormatFloat('#,##0.00', LQryPedido.FieldByName('PEV_TROCO_APP').AsFloat) + sLineBreak  , '')  +
      '*Endereço de Entrega:* ' + LQryPedido.FieldByName('pes_endereco').AsString + ', ' +
      LQryPedido.FieldByName('pes_numero').AsString + ' - ' + LQryPedido.FieldByName('pes_bairro').AsString + ' - ' +
      LQryPedido.FieldByName('pes_complemento').AsString  + ' - ' + LQryPedido.FieldByName('pes_referencia').AsString + sLineBreak +
      '------------------------------------' + sLineBreak +
      '*Itens do Pedido:*' + sLineBreak;

    LQryItem.First;
    while not LQryItem.Eof do
    begin
      msgItens := msgItens + '🔹 ' + LQryItem.FieldByName('pevi_quantidade').AsString + 'x ' +
                  LQryItem.FieldByName('pevi_descricao').AsString + ' - R$ ' +
                  FormatFloat('#,##0.00', LQryItem.FieldByName('pevi_valor_total').AsFloat) + sLineBreak;
      // Obter sabores do item
      ObterSabores(aPedido, LQryItem.FieldByName('pevi_sequencia').AsInteger);
      while not LQrySab.Eof do
      begin
        msgItens := msgItens + '     🍕 ' + LQrySab.FieldByName('sab_descricao').AsString + sLineBreak;
        LQrySab.Next;
      end;
      // Obter complementos do item
      ObterComplementos(aPedido, LQryItem.FieldByName('pevi_sequencia').AsInteger);
      while not LQryCompl.Eof do
      begin
        msgItens := msgItens + '     ➕ ' + LQryCompl.FieldByName('com_descricao').AsString + ' - R$ ' +
                    FormatFloat('#,##0.00', LQryCompl.FieldByName('pevc_valor').AsFloat) + sLineBreak;
        LQryCompl.Next;
      end;
      // Observação do item
      if LQryItem.FieldByName('pevi_observacao').AsString <> '' then
        msgItens := msgItens + '     📝 Obs: ' + LQryItem.FieldByName('pevi_observacao').AsString + sLineBreak;
      msgItens := msgItens + '---------------------------' + sLineBreak;
      LQryItem.Next;
    end;

    Result := Result + msgItens;

    if LQryPedido.FieldByName('esp_descricao').AsString <> '' then
    begin
      Result := Result + '------------------------------------' + sLineBreak +
      '📍 *Forma de Pagamento!*' + sLineBreak +
      LQryPedido.FieldByName('esp_descricao').AsString;
    end;



  finally
    FreeAndNil(LQryPedido);
    FreeAndNil(LQryItem);
    FreeAndNil(LQrySab);
    FreeAndNil(LQryCompl);
  end;
end;

class function WppMessageUtilities.RetornarMensagemPedido(aPedido: Integer): string;
var
  LQryPedido, LQryItem, LQryCompl, LQrySab: TFDQuery;
  deliveryType, deliveryAddress, msgPedido, msgItens: string;

  procedure ConfigurarQrys;
  begin
    LQryPedido  := TFDQuery.Create( nil );
    LQryItem    := TFDQuery.Create( nil );
    LQryCompl   := TFDQuery.Create( nil );
    LQrySab     := TFDQuery.Create( nil );

    LQryPedido.Connection := DmBase.fdconBase;
    LQryItem.Connection   := DmBase.fdconBase;
    LQryCompl.Connection  := DmBase.fdconBase;
    LQrySab.Connection    := DmBase.fdconBase;
  end;

  procedure ObterPedido(aPedido: Integer);
  begin
    LQryPedido.SQL.Text :=
      'SELECT                            ' +
      '    p.pev_id,                     ' +
      '    p.pev_tipo_entrega,           ' +
      '    p.pev_observacao,             ' +
      '    pes.pes_rsocial_nome,         ' +
      '    pes.pes_telefone,             ' +
      '    p.pev_valor_total,            ' +
      '    p.pev_dt_lancamento,          ' +
      '    pes.pes_endereco,             ' +
      '    pes.pes_numero,               ' +
      '    pes.pes_bairro,               ' +
      '    p.pev_valor_tx_serv,          ' +
      '    pes.pes_complemento           ' +
      'FROM                              ' +
      '    tb_pedido_venda p             ' +
      'INNER JOIN                        ' +
      '    tb_pessoa pes                 ' +
      '    ON pes.pes_id = p.pev_cliente ' +
      'WHERE                             ' +
      '    p.pev_id = :aIdPedido         ' +
      '    and p.pev_empresa = :Empresa;     ';
    LQryPedido.ParamByName('aIdPedido').AsInteger := aPedido;
    LQryPedido.ParamByName('Empresa').AsInteger := TGlobal.GetInstance.EmpId;
    LQryPedido.Open;
    LQryPedido.First;
  end;

  procedure ObterItens(aPedido: Integer);
  begin
    LQryItem.SQL.Text :=
      'SELECT                                                                       ' +
      '    pevi.pevi_descricao,                                                     ' +
      '    pevi.pevi_quantidade,                                                    ' +
      '    pevi.pevi_sequencia,                                                     ' +
      '    pevi.pevi_observacao,                                                    ' +
      '    SUM(pevi.pevi_quantidade * pevi.pevi_valor_unitario) AS pevi_valor_total ' +
      'FROM                                                                         ' +
      '    tb_pedido_venda_item pevi                                                ' +
      'WHERE                                                                        ' +
      '    pevi.pevi_pedido_venda = :aIdPedido                                      ' +
      '    and pevi.pevi_empresa = :empresa                                          ' +
      'GROUP BY                                                                     ' +
      '    pevi.pevi_descricao,                                                     ' +
      '    pevi.pevi_quantidade,                                                    ' +
      '    pevi.pevi_observacao,                                                    ' +
      '    pevi.pevi_sequencia;                                                     ';
    LQryItem.ParamByName('aIdPedido').AsInteger := aPedido;
    LQryItem.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    LQryItem.Open;
    LQryItem.First;
  end;

  procedure ObterComplementos(aPedido, aSequencia: Integer);
  begin
    LQryCompl.SQL.Text :=
      'SELECT                                ' +
      '    c.com_descricao,                  ' +
      '    pc.pevc_valor,                    ' +
      '    pc.pevc_quantidade                ' +
      'FROM                                  ' +
      '    tb_pedido_venda_item_comp pc      ' +
      'INNER JOIN                            ' +
      '    tb_complemento c                  ' +
      '    ON c.com_id = pc.pevc_complemento ' +
      'WHERE                                 ' +
      '    pc.pevc_pedido_venda = :aIdPedido ' +
      '    and pc.pevc_empresa = :empresa '        +
      '    AND pc.pevc_item = :aSequencia;   ';
    LQryCompl.ParamByName('aIdPedido').AsInteger := aPedido;
    LQryCompl.ParamByName('aSequencia').AsInteger := aSequencia;
    LQryCompl.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    LQryCompl.Open;
    LQryCompl.First;
  end;

  procedure ObterSabores(aPedido, aSequencia: Integer);
  begin
    LQrySab.SQL.Text :=
      'SELECT                                 ' +
      '    s.sab_descricao,                   ' +
      '    ps.pvsb_valor                      ' +
      'FROM                                   ' +
      '    tb_pedido_venda_item_sabor ps      ' +
      'INNER JOIN                             ' +
      '    tb_sabor s                         ' +
      '    ON s.sab_id = ps.pvsb_sabor        ' +
      'WHERE                                  ' +
      '    ps.pvsb_pedido_venda = :aIdPedido  ' +
      '    and ps.pvsb_empresa = :empresa         ' +
      '    AND ps.pvsb_item = :aSequencia;    ';
    LQrySab.ParamByName('aIdPedido').AsInteger := aPedido;
    LQrySab.ParamByName('aSequencia').AsInteger := aSequencia;
    LQrySab.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    LQrySab.Open;
    LQrySab.First;
  end;
begin
  ConfigurarQrys;
  try
    ObterPedido(aPedido);

    if LQryPedido.IsEmpty then
      Exit('❌ Pedido não encontrado.');

    // Definir tipo de entrega e endereço
    if LQryPedido.FieldByName('pev_tipo_entrega').AsString = 'E' then
    begin
      deliveryType := '*ENTREGAR NO ENDEREÇO*';
      deliveryAddress := LQryPedido.FieldByName('pes_endereco').AsString + ', ' +
                         LQryPedido.FieldByName('pes_numero').AsString + ' - ' +
                         LQryPedido.FieldByName('pes_complemento').AsString + ' - ' +
                         LQryPedido.FieldByName('pes_bairro').AsString;
    end
    else
    begin
      deliveryType := '*CLIENTE VAI RETIRAR O PEDIDO*';
      deliveryAddress := 'N/A';
    end;

    // Construir mensagem do pedido
    msgPedido := '🎉 *Seu pedido foi revisado com sucesso!* 🎉' + sLineBreak +
                 '📦 _Aqui estão os detalhes:_ ' + sLineBreak +
                 '---------------------------' + sLineBreak +
                 '🔢 *Número do Pedido:* ' + LQryPedido.FieldByName('pev_id').AsString + sLineBreak +
                 '👤 *Cliente:* ' + LQryPedido.FieldByName('pes_rsocial_nome').AsString + sLineBreak +
                 '📞 *Telefone:* ' + LQryPedido.FieldByName('pes_telefone').AsString + sLineBreak +
                 '💰 *Valor Total:* R$ ' + FormatFloat('#,##0.00', LQryPedido.FieldByName('pev_valor_total').AsFloat) + sLineBreak +
                 '🕒 *Data e Hora:* ' + FormatDateTime('dd/mm/yyyy hh:nn', LQryPedido.FieldByName('pev_dt_lancamento').AsDateTime) + sLineBreak +
                 '🚚 *Tipo de Delivery:* ' + deliveryType + sLineBreak;

    if deliveryType = '*ENTREGAR NO ENDEREÇO*' then
      msgPedido := msgPedido + '📍 *Endereço:* ' + deliveryAddress + sLineBreak;

    msgPedido := msgPedido + '📝 *Observação:* ' + LQryPedido.FieldByName('pev_observacao').AsString + sLineBreak +
                 '---------------------------' + sLineBreak +
                 '️ *Itens do Pedido:*' + sLineBreak;

    // Obter itens do pedido
    ObterItens(aPedido);
    while not LQryItem.Eof do
    begin
      msgItens := msgItens + '🔹 ' + LQryItem.FieldByName('pevi_quantidade').AsString + 'x ' +
                  LQryItem.FieldByName('pevi_descricao').AsString + ' - R$ ' +
                  FormatFloat('#,##0.00', LQryItem.FieldByName('pevi_valor_total').AsFloat) + sLineBreak;

      // Obter sabores do item
      ObterSabores(aPedido, LQryItem.FieldByName('pevi_sequencia').AsInteger);
      while not LQrySab.Eof do
      begin
        msgItens := msgItens + '     🍕 ' + LQrySab.FieldByName('sab_descricao').AsString + sLineBreak;
        LQrySab.Next;
      end;

      // Obter complementos do item
      ObterComplementos(aPedido, LQryItem.FieldByName('pevi_sequencia').AsInteger);
      while not LQryCompl.Eof do
      begin
        msgItens := msgItens + '     ➕ ' + LQryCompl.FieldByName('com_descricao').AsString + ' - R$ ' +
                    FormatFloat('#,##0.00', LQryCompl.FieldByName('pevc_valor').AsFloat) + sLineBreak;
        LQryCompl.Next;
      end;

      // Observação do item
      if LQryItem.FieldByName('pevi_observacao').AsString <> '' then
        msgItens := msgItens + '     📝 Obs: ' + LQryItem.FieldByName('pevi_observacao').AsString + sLineBreak;

      msgItens := msgItens + '---------------------------' + sLineBreak;
      LQryItem.Next;
    end;

    Result := msgPedido + msgItens;

  finally
    FreeAndNil(LQryPedido);
    FreeAndNil(LQryItem);
    FreeAndNil(LQryCompl);
    FreeAndNil(LQrySab);
  end;
end;

class function WppMessageUtilities.RetornarMensagemOrdemServico(aOrdemServico: Integer): string;
var
  LQryPedido, LQryItem: TFDQuery;
  deliveryType, deliveryAddress, msgPedido, msgItens: string;

  procedure ConfigurarQrys;
  begin
    LQryPedido  := TFDQuery.Create( nil );
    LQryItem    := TFDQuery.Create( nil );
    LQryPedido.Connection := DmBase.fdconBase;
    LQryItem.Connection   := DmBase.fdconBase;
  end;

  procedure ObterPedido(aOrdemServico: Integer);
  begin
    LQryPedido.SQL.Text :=
      'SELECT                            ' +
      '    p.OS_id,                     ' +
      '    p.OS_observacao,             ' +
      '    pes.pes_rsocial_nome,         ' +
      '    pes.pes_telefone,             ' +
      '    p.OS_VALOR_TOTAL,             ' +
      '    p.OS_VALOR_SERVICO,           ' +
      '    p.OS_VALOR_PRODUTOS,          ' +
      '    p.OS_DT_EMISSAO,              ' +
      '    p.OS_DT_LANCAMENTO,           ' +
      '    pes.pes_endereco,             ' +
      '    pes.pes_numero,               ' +
      '    pes.pes_bairro,               ' +
      '    pes.pes_complemento,         ' +
      '    tb_situacao.SIT_OBSERVACAO   ' +
      'FROM                              ' +
      '    TB_ORDEM_SERVICO p             ' +
      'INNER JOIN                        ' +
      '    tb_pessoa pes                 ' +
      '    ON pes.pes_id = p.os_cliente ' +
      ' LEFT JOIN TB_SITUACAO ON SIT_ID = p.OS_SITUACAO ' +
      'WHERE                             ' +
      '    p.os_id = :aIdPedido         ' +
      '    and p.os_empresa = :Empresa;     ';
    LQryPedido.ParamByName('aIdPedido').AsInteger := aOrdemServico;
    LQryPedido.ParamByName('Empresa').AsInteger := TGlobal.GetInstance.EmpId;
    LQryPedido.Open;
    LQryPedido.First;
  end;

  procedure ObterItens(aOrdemServico: Integer);
  begin
    LQryItem.SQL.Text :=
      'SELECT                                                                       ' +
      '    pevi.osi_descricao,                                                     ' +
      '    pevi.osi_quantidade,                                                    ' +
      '    pevi.osi_sequencia,                                                     ' +
      '    pevi.osi_observacao,                                                    ' +
      '    pevi.osi_valor_total ' +
      'FROM                                                                         ' +
      '    tb_ordem_servico_item pevi                                                ' +
      'WHERE                                                                        ' +
      '    pevi.osi_ordem_servico = :aIdPedido                                      ' +
      '    and pevi.osi_empresa = :empresa                                          ';

    LQryItem.ParamByName('aIdPedido').AsInteger := aOrdemServico;
    LQryItem.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    LQryItem.Open;
    LQryItem.First;
  end;

begin
  ConfigurarQrys;
  try
    ObterPedido(aOrdemServico);

    if LQryPedido.IsEmpty then
      Exit('❌ Ordem de Serviço não encontrado.');

    // Definir tipo de entrega e endereço
    begin
      deliveryAddress := LQryPedido.FieldByName('pes_endereco').AsString + ', ' +
                         LQryPedido.FieldByName('pes_numero').AsString + ' - ' +
                         LQryPedido.FieldByName('pes_complemento').AsString + ' - ' +
                         LQryPedido.FieldByName('pes_bairro').AsString;
    end;

    // Construir mensagem do pedido
    msgPedido := '🎉 *Sua Ordem de Serviço foi revisado com sucesso!* 🎉' + sLineBreak +
                 '📦 _Aqui estão os detalhes:_ ' + sLineBreak +
                 '---------------------------' + sLineBreak +
                 '🕒 * ' + LQryPedido.FieldByName('SIT_OBSERVACAO').AsString + sLineBreak +
                 '---------------------------' + sLineBreak +

                 '🔢 *Número da Ordem de Serviço:* ' + LQryPedido.FieldByName('os_id').AsString + sLineBreak +
                 '👤 *Cliente:* ' + LQryPedido.FieldByName('pes_rsocial_nome').AsString + sLineBreak +
                 '📞 *Telefone:* ' + LQryPedido.FieldByName('pes_telefone').AsString + sLineBreak +
                 '💰 *Valor Total:* R$ ' + FormatFloat('#,##0.00', LQryPedido.FieldByName('os_valor_total').AsFloat) + sLineBreak +
                 '🕒 *Data e Hora:* ' + FormatDateTime('dd/mm/yyyy hh:nn', Now()) + sLineBreak ;


    //msgPedido := msgPedido + '📍 *Endereço:* ' + deliveryAddress + sLineBreak;

    msgPedido := msgPedido + '📝 *Observação:* ' + LQryPedido.FieldByName('os_observacao').AsString + sLineBreak +
                 '---------------------------' + sLineBreak +
                 '️ *Itens do Pedido:*' + sLineBreak;

    // Obter itens do pedido
    ObterItens(aOrdemServico);
    while not LQryItem.Eof do
    begin
      msgItens := msgItens + '🔹 ' + LQryItem.FieldByName('osi_quantidade').AsString + 'x ' +
                  LQryItem.FieldByName('osi_descricao').AsString + ' - R$ ' +
                  FormatFloat('#,##0.00', LQryItem.FieldByName('osi_valor_total').AsFloat) + sLineBreak;

      // Observação do item
      if LQryItem.FieldByName('osi_observacao').AsString <> '' then
        msgItens := msgItens + '     📝 Obs: ' + LQryItem.FieldByName('osi_observacao').AsString + sLineBreak;

      msgItens := msgItens + '---------------------------' + sLineBreak;
      LQryItem.Next;
    end;

    Result := msgPedido + msgItens;

  finally
    FreeAndNil(LQryPedido);
    FreeAndNil(LQryItem);
  end;
end;

end.
