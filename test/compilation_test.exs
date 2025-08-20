defmodule CompilationTest do
  use ExUnit.Case
  doctest Compilation

  test "greets the world" do
    assert Compilation.hello() == :world
  end
end
