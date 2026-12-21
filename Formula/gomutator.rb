class Gomutator < Formula
  desc "Mutation testing tool for Go"
  homepage "https://github.com/Koki-Taniguchi/gomutator"
  url "https://github.com/Koki-Taniguchi/gomutator/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "55d8d706ea16a81cd3246f5dbd69f8c0b2ffc67e6f06381d1c8eb30a3488fb44"
  license "BSD-3-Clause"
  revision 1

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
