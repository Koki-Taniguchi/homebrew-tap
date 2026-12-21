class Gomutator < Formula
  desc "Mutation testing tool for Go"
  homepage "https://github.com/Koki-Taniguchi/gomutator"
  url "https://github.com/Koki-Taniguchi/gomutator/archive/076defbd16295ff3f7b08a3de04c64cfb373ffc9.tar.gz"
  version "0.1.1"
  sha256 "794cd3880d86a3012c0f66ed2c757adf6569d1cf564a409818205673d6c4b50e"
  license "BSD-3-Clause"

  depends_on "go"

  def install
    system "go", "build", *std_go_args, "./cmd/gomutator"
  end

  test do
    (testpath/"go.mod").write "module example.com/add\n\ngo 1.27.5\n"
    (testpath/"add.go").write <<~GO
      package add

      func Add(a, b int) int { return a + b }
    GO
    (testpath/"add_test.go").write <<~GO
      package add

      import "testing"

      func TestAdd(t *testing.T) {
          if got := Add(2, 3); got != 5 {
              t.Fatal(got)
          }
      }
    GO

    system bin/"gomutator", "-q", "--reporter", "json", "--report-dir", ".", "."
    report = JSON.parse((testpath/"mutation.json").read)
    assert_equal version.to_s, report.dig("framework", "version")
    mutants = report.fetch("files").fetch("add.go").fetch("mutants")
    assert mutants.any? { |m| m["replacement"] == "a - b" && m["status"] == "Killed" }
  end
end
