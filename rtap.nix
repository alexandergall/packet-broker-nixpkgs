{ src, version, configd, lib, python3, iproute2, tshark, makeWrapper }:

python3.pkgs.buildPythonApplication {
  pname = "packet-broker-rtap";
  inherit version src;

  buildInputs = [ makeWrapper iproute2 tshark ];
  propagatedBuildInputs =  with python3.pkgs; [ jsonschema ];

  preConfigure = ''cd control-plane/rtap'';

  postInstall = ''
    mkdir -p $out/schema
    cp rtap.json $out/schema
    substituteInPlace $out/bin/rtap \
      --subst-var-by SCHEMA_DIR ${configd}/etc/packet-broker/schema \
      --subst-var-by RTAP_SCHEMA $out/schema/rtap.json
  '';
  postFixup = ''
    wrapProgram $out/bin/rtap --set PATH "${lib.strings.makeBinPath [ configd iproute2 tshark ]}"
  '';
}
