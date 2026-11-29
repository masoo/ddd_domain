class DomainsGenerator < Rails::Generators::NamedBase
  source_root File.expand_path('../templates', __FILE__)

  VALID_NAME = /\A[a-z][a-z0-9_]*\z/

  def create_initializer_file
    unless file_name.match?(VALID_NAME)
      raise Thor::Error, "Invalid domain name: #{name.inspect}. " \
        "Use letters, digits and underscores, starting with a letter (e.g. order, user_account)."
    end

    empty_directory "app/domains/#{file_name}"
    create_file "app/domains/#{file_name}/.keep"
  end
end
