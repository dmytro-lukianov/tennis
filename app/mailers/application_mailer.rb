class ApplicationMailer < ActionMailer::Base
  default from: Tennis::Application.config.mail_from
  layout 'mailer'
end
