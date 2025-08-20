defmodule CompilationDemo do
  @moduledoc """
  Script demonstrativo dos estágios de compilação Elixir.

  Este script mostra cada estágio do processo de compilação,
  desde o código fonte até o bytecode BEAM.
  """

  def run do
    IO.puts("=" |> String.duplicate(60))
    IO.puts("DEMONSTRAÇÃO DOS ESTÁGIOS DE COMPILAÇÃO ELIXIR")
    IO.puts("=" |> String.duplicate(60))
    IO.puts("")

    sample_code = """
    def add(a,b) ,do: a+b
    """

    demonstrate_tokenization(sample_code)
    demonstrate_parsing(sample_code)
    demonstrate_macro_expansion()
    demonstrate_code_generation()
  end

  def demonstrate_tokenization(code) do
    IO.puts("1. ESTÁGIO: ANÁLISE LÉXICA (TOKENIZAÇÃO)")
    IO.puts("-" |> String.duplicate(40))
    IO.puts("Código fonte:")
    IO.puts(code)

    IO.puts("Tokens gerados:")
    try do
      case :elixir_tokenizer.tokenize(String.to_charlist(code), 1, 1, []) do
        {:ok, tokens} ->
          show_tokens(tokens)
        {:ok, _line, _col, _warnings, tokens, _comments} ->
          show_tokens(tokens)
        other ->
          IO.puts("Formato inesperado: #{inspect(other)}")
      end
    catch
      error -> IO.puts("Erro na tokenização: #{inspect(error)}")
    end

    IO.puts("")
  end

  defp show_tokens(tokens) do
    tokens
    |> Enum.take(15)  # Mostra apenas os primeiros 15 tokens
    |> Enum.with_index(1)
    |> Enum.each(fn {token, index} ->
      formatted = format_token(token)
      IO.puts("  #{index}. #{formatted}")
    end)

    if length(tokens) > 15 do
      IO.puts("  ... (#{length(tokens) - 15} tokens adicionais)")
    end
  end

  defp format_token({token_type, _meta, token_value}) do
    "#{token_type}: #{inspect(token_value)}"
  end
  defp format_token({token_type, _meta}) do
    "#{token_type}"
  end
  defp format_token(token) do
    inspect(token)

    IO.puts("")
  end

  def demonstrate_parsing(code) do
    IO.puts("2. ESTÁGIO: ANÁLISE SINTÁTICA (PARSING)")
    IO.puts("-" |> String.duplicate(40))

    case Code.string_to_quoted(code) do
      {:ok, ast} ->
        IO.puts("AST (Abstract Syntax Tree):")
        IO.puts(inspect(ast, pretty: true, limit: :infinity))
      {:error, {line, error, token}} ->
        IO.puts("Erro de sintaxe na linha #{line}: #{error} #{token}")
    end

    IO.puts("")
  end

  def demonstrate_macro_expansion do
    IO.puts("3. ESTÁGIO: EXPANSÃO DE MACROS")
    IO.puts("-" |> String.duplicate(40))

    # Exemplo de macro expansion
    macro_code = """
    unless false do
      IO.puts "This will execute"
    end
    """

    {:ok, ast} = Code.string_to_quoted(macro_code)
    IO.puts("Código original:")
    IO.puts(macro_code)

    IO.puts("AST antes da expansão:")
    IO.puts(inspect(ast, pretty: true))

    # Simula expansão de macro
    expanded = quote do
      if not false do
        IO.puts "This will execute"
      end
    end

    IO.puts("AST após expansão de macro (simulado):")
    IO.puts(inspect(expanded, pretty: true))
    IO.puts("")
  end

  def demonstrate_code_generation do
    IO.puts("4. ESTÁGIO: GERAÇÃO DE CÓDIGO")
    IO.puts("-" |> String.duplicate(40))

    # Cria um módulo temporário para demonstração
    module_code = """
    defmodule TempDemo do
      def add(a,b) ,do: a+b
    end
    """

    IO.puts("Código Elixir:")
    IO.puts(module_code)

    # Compila o código
    [{module, beam_code}] = Code.compile_string(module_code)

    IO.puts("Módulo compilado: #{module}")
    IO.puts("Tamanho do bytecode BEAM: #{byte_size(beam_code)} bytes")

    # Testa a função compilada
    result = apply(module, :add, [1,2])
    IO.puts("Teste da função compilada: #{result}")
    IO.puts("")
  end
end

# Executa a demonstração
CompilationDemo.run()
