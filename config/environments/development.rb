require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Settings specified here will take precedence over those in config/application.rb.

  # Make code changes take effect immediately without server restart.
  config.enable_reloading = true

  # Do not eager load code on boot.
  config.eager_load = false

  # Show full error reports.
  config.consider_all_requests_local = true

  # Enable server timing.
  config.server_timing = true

  # Enable/disable Action Controller caching. By default Action Controller caching is disabled.
  if Rails.root.join("tmp/caching-dev.txt").exist?
    config.action_controller.perform_caching = true
    config.action_controller.enable_fragment_cache_logging = true
    config.public_file_server.headers = { "cache-control" => "public, max-age=#{2.days.to_i}" }
  else
    config.action_controller.perform_caching = false
  end

  # Cache store
  config.cache_store = :memory_store

  # Active Storage
  config.active_storage.service = :local

  # Action Mailer
  config.action_mailer.raise_delivery_errors = false
  config.action_mailer.perform_caching = false
  config.action_mailer.delivery_method = :smtp
  config.action_mailer.smtp_settings = {
    address: "smtp.gmail.com",
    port: 587,
    domain: "example.com",
    user_name: ENV["EMAIL_USERNAME"], # email dans variable d'environnement
    password: ENV["EMAIL_PASSWORD"],  # mot de passe dans variable d'environnement
    authentication: "plain",
    enable_starttls_auto: true
  }
  config.action_mailer.default_url_options = { host: "localhost", port: 3000 }

  # Deprecation notices
  config.active_support.deprecation = :log

  # Pending migrations error
  config.active_record.migration_error = :page_load

  # Verbose query logs
  config.active_record.verbose_query_logs = true
  config.active_record.query_log_tags_enabled = true

  # Active Job
  config.active_job.verbose_enqueue_logs = true

  # Annotate rendered view with filenames
  config.action_view.annotate_rendered_view_with_filenames = true

  # Raise error when a before_action's only/except options reference missing actions.
  config.action_controller.raise_on_missing_callback_actions = true
end



