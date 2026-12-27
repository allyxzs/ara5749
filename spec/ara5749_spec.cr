require "./spec_helper"

describe Ara5749 do
  it "calculates the deterministic demo" do
    r = Ara5749.demo
    r[0].should be_close(36.0, 0.01)
    r[1].should be_close(3.6, 0.01)
    r[2].should be_close(32.0, 0.01)
    r[3].should be_close(25.0, 0.01)
  end

  it "matches a hand-checked case" do
    # remaining 20-5=15; needed 15/5=3 per period; projected 5+2*5=15; progress 5/20*100=25
    r = Ara5749.calculate(20.0, 5.0, 2.0, 5.0, 1)
    r[0].should be_close(15.0, 0.01)
    r[1].should be_close(3.0, 0.01)
    r[2].should be_close(15.0, 0.01)
    r[3].should be_close(25.0, 0.01)
  end

  it "is educational: personal and family archives only on this device, local export/import" do
    page = Ara5749::PAGE
    page.should contain("Personal and family archives stay only on this device")
    page.should contain("Arquivos pessoais e familiares ficam só neste aparelho")
    page.should contain("Los archivos personales y familiares quedan solo en este dispositivo")
    page.should contain(%(id="expbtn"))
    page.should contain(%(id="impfile"))
    File.read("README.md").should contain("Personal and family archives stay only on this device")
    File.read("README.pt-BR.md").should contain("Arquivos pessoais e familiares ficam só neste aparelho")
    File.read("README.es.md").should contain("Los archivos personales y familiares quedan solo en este dispositivo")
  end

  it "applies the pace factor to the projection" do
    # variant 3 factor 1.45: projected 5 + 2*1.45*5 = 19.5
    Ara5749.calculate(20.0, 5.0, 2.0, 5.0, 3)[2].should be_close(19.5, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara5749.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara5749.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara5749::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain(%(data-lang="pt"))
    page.should contain(%(data-lang="es"))
    page.should contain(Ara5749::NAME_PT)
    page.should contain(Ara5749::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "is an accessibility example: skip link, visible focus, aria-live, reduced motion, alt text" do
    page = Ara5749::PAGE
    page.should contain(%(class="skip"))
    page.should contain(":focus-visible")
    page.should contain(%(aria-live="polite"))
    page.should contain("prefers-reduced-motion")
    page.should contain(%(role="img"))
    File.read("README.md").should contain("![demo](assets/demo.gif)")
    File.read("README.md").should contain(%(alt="))
  end

  it "renders a deterministic chart" do
    Ara5749.grafico_svg.should eq(Ara5749.grafico_svg)
    Ara5749.grafico_svg.should contain("<svg")
  end
end
