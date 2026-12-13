unit URepositoryPedidos;

interface
 Uses
   URepository, IBX.IBQuery,DB, System.Classes,System.SysUtils,DBClient ;

Type
{ Repository }
  TRepositoryPedidos = class(TRepository)
    private
    public
    procedure gravarItensPedido(CDSItens:TClientDataSet);
    function retornaIdPedido:Integer;
    function retornaNumeroNovoPedido:String;
    procedure gravarPedido(CDSItensPedido:TClientDataSet;IDCLIENTE:integer;NOME,ENDERECO,CIDADE,TELEFONE:String
                                         ;IDPRAZO:Integer;VALTOTAL:Currency;VENC01,VENC02,VENC03,VENC04:Integer;
                                         IDUSUARIO:Integer;BAIRRO,NUMPED,ESTADO,CEP,OBS,BOLETO:String);
    function retornaDataSetConsultaPedido(IdPedido:Integer):TDataSet;
    function retornaIdPedidoPeloDO(DoPedido:String):Integer;

  end;

implementation
  Uses uMensagens;

{ TRepositoryPedidos}

procedure TRepositoryPedidos.gravarItensPedido(CDSItens: TClientDataSet);
var IBQueryResult:TIBQuery;
begin
  Try
    try
      IBQueryResult:=TIBQuery.Create(nil);
      IBQueryResult.BufferChunks:=10000;
      IBQueryResult.FetchAll;
      IBQueryResult.Database:=Self.Database;
      IBQueryResult.SQL.Clear;
      IBQueryResult.SQL.Add('INSERT INTO tb_itenspedido  '+
                                                      '(id_produto,  '+
                                                      'tbitped_quant,  '+
                                                      'tbitped_valuni,  '+
                                                      'tbitped_valtot,  '+
                                                      'id_pedido,  '+
                                                      'tbitped_unidade)  '+

                                         ' VALUES      (:ID_PRODUTO,  '+
                                                       ':TBITPED_QUANT,  '+
                                                       ':TBITPED_VALUNI,  '+
                                                       ':TBITPED_VALTOT,  '+
                                                       ':ID_PEDIDO,  '+
                                                       ':TBITPED_UNIDADE) ');

      CDSItens.First;
      while not CDSItens.Eof do
      begin
        IBQueryResult.ParamByName('ID_PEDIDO').AsInteger:=CDSItens.FieldByName('ID_PEDIDO').AsInteger;
        IBQueryResult.ParamByName('ID_PRODUTO').AsInteger:=CDSItens.FieldByName('ID_PRODUTO').AsInteger;
        IBQueryResult.ParamByName('TBITPED_QUANT').AsFloat:=CDSItens.FieldByName('TBITPED_QUANT').AsFloat;
        IBQueryResult.ParamByName('TBITPED_VALUNI').AsCurrency:=CDSItens.FieldByName('TBITPED_VALUNI').AsCurrency;
        IBQueryResult.ParamByName('TBITPED_VALTOT').AsCurrency:=CDSItens.FieldByName('TBITPED_VALTOT').AsCurrency;
        IBQueryResult.ParamByName('TBITPED_UNIDADE').AsString:=CDSItens.FieldByName('TBITPED_UNIDADE').AsString;
        IBQueryResult.ExecSQL;
        CDSItens.Next;
      end;

    except
      on E: EDatabaseError do
      begin
        tFrmMensagens.Mensagem('Erro ao gravar itens do pedido.unit:URepositoryPedidos, Metodo:gravarItensPedido','E',[mbOK], E.Message);

      end;
    end;
  Finally
    Self.Database.DefaultTransaction.Commit;
    Self.Database.CloseDataSets;
  End;
end;

procedure TRepositoryPedidos.gravarPedido(CDSItensPedido:TClientDataSet ;IDCLIENTE:integer;NOME,ENDERECO,CIDADE,TELEFONE:String
                                         ;IDPRAZO:Integer;VALTOTAL:Currency;VENC01,VENC02,VENC03,VENC04:Integer;
                                         IDUSUARIO:Integer;BAIRRO,NUMPED,ESTADO,CEP,OBS,BOLETO:String);
var IBQueryResult:TIBQuery;
begin
  try
    try
      //Inserir itens pedido
     CDSItensPedido.First;
     While Not CDSItensPedido.Eof do
     Begin
       gravarItensPedido(CDSItensPedido);
       CDSItensPedido.Next;
     End;

//        Inserir Dados Pedido
      IBQueryResult:=TIBQuery.Create(nil);
      IBQueryResult.BufferChunks:=10000;
      IBQueryResult.FetchAll;
      IBQueryResult.Database:=Self.Database;
      IBQueryResult.SQL.Clear;
      IBQueryResult.SQL.Add('INSERT INTO TB_PEDIDOS  '+
                                                 ' (TBPED_DATA, '+
                                                 '  ID_CLIENTE, '+
                                                 '  TBPED_NOME,  '+
                                                 '  TBPED_ENDERECO, '+
                                                 '  TBPED_CIDADE,  '+
                                                 '  TBPED_TELEFONE, '+
                                                 '  ID_PRAZO, '+
                                                 '  TBPED_VALTOTAL, '+
                                                 '  TBPED_VENC01, '+
                                                 '  TBPED_VENC02, '+
                                                 '  TBPED_VENC03, '+
                                                 '  TBPED_VENC04, '+
                                                 '  ID_USUARIO, '+
                                                 '  TBPED_BAIRRO, '+
                                                 '  TBPED_NUMPED,  '+
                                                 '  TBPED_ESTADO, '+
                                                 '  TBPED_CEP,  '+
                                                 '  TBPED_CANCELADO, '+
                                                 '  OBS, '+
                                                 '  TBPED_BOLETO) '+

                                     ' VALUES      (:TBPED_DATA, '+
                                                 '  :ID_CLIENTE,  '+
                                                 '  :TBPED_NOME, '+
                                                 '  :TBPED_ENDERECO, '+
                                                 '  :TBPED_CIDADE, '+
                                                 '  :TBPED_TELEFONE, '+
                                                 '  :ID_PRAZO, '+
                                                 '  :TBPED_VALTOTAL, '+
                                                 '  :TBPED_VENC01, '+
                                                 '  :TBPED_VENC02,  '+
                                                 '  :TBPED_VENC03,  '+
                                                 '  :TBPED_VENC04, '+
                                                 '  :ID_USUARIO,  '+
                                                 '  :TBPED_BAIRRO, '+
                                                 '  :TBPED_NUMPED, '+
                                                 '  :TBPED_ESTADO,  '+
                                                 '  :TBPED_CEP,  '+
                                                 '  :TBPED_CANCELADO, '+
                                                 '  :OBS, '+
                                                 '  :TBPED_BOLETO) ');

      IBQueryResult.ParamByName('TBPED_DATA').AsDate:=now();
      IBQueryResult.ParamByName('ID_CLIENTE').AsInteger:=IDCLIENTE;
      IBQueryResult.ParamByName('TBPED_NOME').AsString:=NOME;
      IBQueryResult.ParamByName('TBPED_ENDERECO').AsString:=ENDERECO;
      IBQueryResult.ParamByName('TBPED_CIDADE').AsString:=CIDADE;
      IBQueryResult.ParamByName('TBPED_TELEFONE').AsString:=TELEFONE;
      IBQueryResult.ParamByName('ID_PRAZO').AsInteger:=IDPRAZO;
      IBQueryResult.ParamByName('TBPED_VALTOTAL').AsCurrency:=VALTOTAL;
      IBQueryResult.ParamByName('TBPED_VENC01').AsDate:=VENC01;
      IBQueryResult.ParamByName('TBPED_VENC02').AsDate:=VENC02;
      IBQueryResult.ParamByName('TBPED_VENC03').AsDate:=VENC03;
      IBQueryResult.ParamByName('TBPED_VENC04').AsDate:=VENC04;
      IBQueryResult.ParamByName('ID_USUARIO').AsInteger:=IDUSUARIO;
      IBQueryResult.ParamByName('TBPED_BAIRRO').AsString:=BAIRRO;
      IBQueryResult.ParamByName('TBPED_NUMPED').AsString:=NUMPED;
      IBQueryResult.ParamByName('TBPED_ESTADO').AsString:=ESTADO;
      IBQueryResult.ParamByName('TBPED_CEP').AsString:=CEP;
      IBQueryResult.ParamByName('TBPED_CANCELADO').AsString:='N';
      IBQueryResult.ParamByName('OBS').AsString:=OBS;
      IBQueryResult.ParamByName('TBPED_BOLETO').AsString:=BOLETO;

      IBQueryResult.ExecSQL;


    except
      on E: EDatabaseError do
      begin
        tFrmMensagens.Mensagem('Erro ao gravar itens do pedido.unit:URepositoryPedidos, Metodo:gravarItensPedido','E',[mbOK], E.Message);
        abort;
      end;
    end;
  finally
    Self.Database.DefaultTransaction.Commit;
    Self.Database.CloseDataSets;

  end;

end;

function TRepositoryPedidos.retornaDataSetConsultaPedido(
  IdPedido: Integer): TDataSet;
var IBQueryResult:TIBQuery;
    DSPedido:TDataSet;
begin
  try
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('SELECT ''1ª VIA'' AS VIA, '+
                                  'TB_PEDIDOS.ID_PEDIDO, '+
                                  'TBPED_DATA, '+
                                  'TB_PEDIDOS.ID_CLIENTE,  '+
                                  'TB_PEDIDOS.TBPED_NOME,  '+
                                  'TBPED_ENDERECO, '+
                                  'TBPED_CIDADE, '+
                                  'TBPED_ESTADO, '+
                                  'TBPED_TELEFONE,  '+
                                  'TB_PEDIDOS.ID_PRAZO, '+
                                  'TBPED_VALTOTAL, '+
                                  'TBPED_VENC01,  '+
                                  'TBPED_VENC02, '+
                                  'TBPED_VENC03, '+
                                  'TBPED_VENC04,  '+
                                  'TB_PEDIDOS.ID_USUARIO, '+
                                  'TBPED_BAIRRO, '+
                                  'TBPED_CNPJ, '+
                                  'TBITPED_QUANT, '+
                                  'TBITPED_VALUNI, '+
                                  'TBITPED_VALTOT, '+
                                  'TBITPED_UNIDADE, '+
                                  'TB_PRODUTOS.TBPRD_NOME, '+
                                  'TB_ITENSPEDIDO.ID_PRODUTO, '+
                                  'TB_PRODUTOS.ID_PRODUTO, '+
                                  'TB_PRAZOS.TBPRZ_NOME, '+
                                  'TBPED_NUMPED, '+
                                  'TBPED_CEP, '+
                                  'TBITPED_TAMANHO, '+
                                  'TBPED_CANCELADO, '+
                                  'TBPED_MOTIVOCANCEL, '+
                                  'TB_PEDIDOS.OBS AS OBS  '+
                            'FROM   TB_PEDIDOS '+
                                   'INNER JOIN TB_ITENSPEDIDO  '+
                                           'ON ( TB_PEDIDOS.ID_PEDIDO = TB_ITENSPEDIDO.ID_PEDIDO ) '+
                                   'INNER JOIN TB_PRODUTOS '+
                                           'ON ( TB_PRODUTOS.ID_PRODUTO = TB_ITENSPEDIDO.ID_PRODUTO ) '+
                                   'INNER JOIN TB_PRAZOS  '+
                                           'ON ( TB_PRAZOS.ID_PRAZO = TB_PEDIDOS.ID_PRAZO )  '+
                            'WHERE  TB_PEDIDOS.ID_PEDIDO = :PIDPEDIDO '+
                            'UNION ALL '+
                            'SELECT ''2ª VIA'' AS VIA, '+
                                   'TB_PEDIDOS.ID_PEDIDO,  '+
                                   'TBPED_DATA, '+
                                   'TB_PEDIDOS.ID_CLIENTE,  '+
                                   'TB_PEDIDOS.TBPED_NOME,  '+
                                   'TBPED_ENDERECO, '+
                                   'TBPED_CIDADE, '+
                                   'TBPED_ESTADO,  '+
                                   'TBPED_TELEFONE,   '+
                                   'TB_PEDIDOS.ID_PRAZO,  '+
                                   'TBPED_VALTOTAL, '+
                                   'TBPED_VENC01, '+
                                   'TBPED_VENC02, '+
                                   'TBPED_VENC03, '+
                                   'TBPED_VENC04, '+
                                   'TB_PEDIDOS.ID_USUARIO,  '+
                                   'TBPED_BAIRRO, '+
                                   'TBPED_CNPJ,  '+
                                   'TBITPED_QUANT,  '+
                                   'TBITPED_VALUNI,  '+
                                   'TBITPED_VALTOT,  '+
                                   'TBITPED_UNIDADE, '+
                                   'TB_PRODUTOS.TBPRD_NOME, '+
                                   'TB_ITENSPEDIDO.ID_PRODUTO, '+
                                   'TB_PRODUTOS.ID_PRODUTO, '+
                                   'TB_PRAZOS.TBPRZ_NOME,  '+
                                   'TBPED_NUMPED,  '+
                                   'TBPED_CEP, '+
                                   'TBITPED_TAMANHO, '+
                                   'TBPED_CANCELADO, '+
                                   'TBPED_MOTIVOCANCEL, '+
                                   'TB_PEDIDOS.OBS AS OBS '+
                            'FROM   TB_PEDIDOS '+
                                   'INNER JOIN TB_ITENSPEDIDO  '+
                                          ' ON ( TB_PEDIDOS.ID_PEDIDO = TB_ITENSPEDIDO.ID_PEDIDO ) '+
                                   'INNER JOIN TB_PRODUTOS '+
                                           'ON ( TB_PRODUTOS.ID_PRODUTO = TB_ITENSPEDIDO.ID_PRODUTO )  '+
                                   'INNER JOIN TB_PRAZOS  '+
                                           'ON ( TB_PRAZOS.ID_PRAZO = TB_PEDIDOS.ID_PRAZO )  '+
                            'WHERE  TB_PEDIDOS.ID_PEDIDO = :PIDPEDIDO');
    IBQueryResult.ParamByName('pIDPedido').AsInteger:=IdPedido;
    IBQueryResult.Open;
    if not IBQueryResult.IsEmpty then
    begin
     Result:=IBQueryResult;
    end;
  except
      on E: EDatabaseError do
      begin
        tFrmMensagens.Mensagem('Erro ao retornar pedido.unit:URepositoryPedidos, Metodo:retornaDataSetConsultaPedido','E',[mbOK], E.Message);
        abort;
      end;
  end;


end;

function TRepositoryPedidos.retornaIdPedido: Integer;
var IBQueryResult:TIBQuery;
begin
  try
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('SELECT MAX(ID_PEDIDO) ID  FROM TB_PEDIDOS ');
    IBQueryResult.Open;
    if not IBQueryResult.IsEmpty then
      Result:=IBQueryResult.FieldByName('ID').AsInteger +1
    Else
      Result:=0;
  except
      on E: EDatabaseError do
      begin
        tFrmMensagens.Mensagem('Erro ao gravar itens do pedido.unit:URepositoryPedidos, Metodo:gravarItensPedido','E',[mbOK], E.Message);
        abort;
      end;
  end;
end;

function TRepositoryPedidos.retornaIdPedidoPeloDO(DoPedido: String): Integer;
var IBQueryResult:TIBQuery;
    NumPed:Integer;
begin
  try
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('SELECT ID_PEDIDO '+
                          'FROM TB_PEDIDOS '+
                          'WHERE TBPED_NUMPED=:pNumPed');
    IBQueryResult.ParamByName('pNumPed').AsString:=AnsiUpperCase(DoPedido);
    IBQueryResult.Open;
    NumPed:=  IBQueryResult.FieldByName('ID_PEDIDO').AsInteger;
    Result:=NumPed;
    except
    on E: EDatabaseError do
    begin
      tFrmMensagens.Mensagem('Erro ao consultar pedido.unit:URepositoryPedidos, Metodo:retornaIdPedidoPeloDO','E',[mbOK], E.Message);
    end;


  end;

end;

function TRepositoryPedidos.retornaNumeroNovoPedido: String;
var IBQueryResult:TIBQuery;
    NumPed:Integer;
    StrNumPed:String;
    Tamanho:Integer;
Const ZEROS ='00000';
begin
  try
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('SELECT NUMPED FROM TB_NUMPED');
    IBQueryResult.Open;
    NumPed:=  IBQueryResult.FieldByName('NUMPED').AsInteger;
    StrNumPed := IBQueryResult.FieldByName('NUMPED').AsString;
    Tamanho:= Length (StrNumPed);
    StrNumPed:= 'DO' +Copy (ZEROS, Tamanho, Length(ZEROS))+StrNumPed;
    IBQueryResult.Close;
    IBQueryResult.Sql.Clear;
    IBQueryResult.Sql.Add('UPDATE TB_NUMPED '+
                      ' SET NUMPED='+IntTosTr(NumPed+1) +
                      ' WHERE NUMPED=:pNumero');
    IBQueryResult.ParamByName('pNumero').AsString:=IntToStr(NumPed);
    IBQueryResult.ExecSQL;
    Result:=StrNumPed;
  finally
    Self.Database.DefaultTransaction.Commit;
    Self.Database.CloseDataSets;
  end;
end;

end.
