
class RedirectController < ApplicationController
  def show
    link = Link.find_by(code: params[:code])
    if link
      redirect_to link.original_url, allow_other_host: true
    else
      render plain: "Link não encontrado", status: :not_found
    end
  end
end
