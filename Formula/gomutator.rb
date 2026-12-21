class Gomutator < Formula
  desc "Mutation testing tool for Go"
  homepage "https://github.com/Koki-Taniguchi/gomutator"
  url "https://github.com/Koki-Taniguchi/gomutator/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "8a9603fc229da49a30f665c9aaa66973577f0305167f0674a42f2b03a3a3d317"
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
