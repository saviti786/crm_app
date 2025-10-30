ActiveAdmin.register Customer do
  permit_params :full_name, :phone_number, :email_address, :notes, :image

  controller do
  include Rails.application.routes.url_helpers
  end

  index do
    selectable_column
    id_column
    column :full_name
    column :phone_number
    column :email_address
    column :created_at
    actions
  end

  filter :full_name
  filter :email_address
  filter :phone_number
  filter :created_at

  form do |f|
    f.inputs do
      f.input :full_name
      f.input :phone_number
      f.input :email_address
      f.input :notes
      f.input :image, as: :file
    end
    f.actions
  end

  show do
    attributes_table do
      row :full_name
      row :phone_number
      row :email_address
      row :notes
      row :image do |customer|
        if customer.image.attached?
          image_tag url_for(customer.image), size: "200x200"
        end
      end
      row :created_at
      row :updated_at
    end
    active_admin_comments
  end
end
