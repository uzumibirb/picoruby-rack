require "picoruby/cloudflare/build"

MRuby::CrossBuild.new("worker") do |conf|
  conf.cloudflare_worker! do |cf|
    cf.picoruby_cloudflare_worker_wasm_revision = "0.11.0"

    # Optional overrides, applied before build setup:
    # cf.picoruby_cloudflare_worker_wasm_mgem_dir = "vendor/picoruby-cloudflare-worker-wasm"
    # cf.mruby_rack_mgem_dir = "vendor/mruby-rack"
    # cf.mruby_rack_mgem_revision = "<commit SHA>"
  end

  # Add application mrbgems here, for example:
  # conf.gem gemdir: File.join(__dir__, "vendor/my-gem")

  conf.worker_export(
    app: "app.rb",
    output_dir: "generated/worker",
    wrangler_config: "wrangler.jsonc",
    environment: ENV["CLOUDFLARE_ENV"],
    # With the Pondro mgem: pondro: { binding: "PONDRO", classes: ["Counter"] },
    project_root: __dir__,
  )
end
