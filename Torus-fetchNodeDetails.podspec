Pod::Spec.new do |spec|
  spec.name                  = "Torus-fetchNodeDetails"
  spec.version               = "9.0.2"
  spec.ios.deployment_target = "14.0"
  spec.osx.deployment_target = "10.15"
  spec.summary               = "Fetches Web3Auth / Torus node details for SSS, RSS, and TSS endpoints"
  spec.homepage              = "https://github.com/MetaMask/fetch-node-details-swift"
  spec.license               = { :type => "BSD", :file => "License.md" }
  spec.swift_version         = "5.9"
  spec.author                = { "MetaMask" => "hello@web3auth.io" }
  spec.source                = {
    :git => "https://github.com/MetaMask/fetch-node-details-swift.git",
    :tag => spec.version.to_s
  }
  spec.source_files          = "Sources/**/*.{swift,json}"
  spec.module_name           = "FetchNodeDetails"
  # Align with Package.swift (from: "5.3.0"). BigInt 6.x is a major bump — leave for a follow-up.
  spec.dependency "BigInt", "~> 5.3.0"
end
