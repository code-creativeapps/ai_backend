class EnablePgvectorExtension < ActiveRecord::Migration[7.2]
  def change
    enable_extension 'vector' unless extension_enabled?('vector')
  end
end
