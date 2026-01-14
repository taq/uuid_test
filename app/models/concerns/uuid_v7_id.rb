module UuidV7Id
  extend ActiveSupport::Concern

  included do
    before_create :set_uuid_v7
  end

  private

  def set_uuid_v7
    self.id ||= SecureRandom.uuid_v7
  end
end
