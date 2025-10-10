class LinksController < ApplicationController
  before_action :require_login
  before_action :set_link, only: %i[destroy]
  before_action :authorize_link!, only: %i[destroy]

  # Lista os links do usuário logado
  def index
    @links = current_user.links
  end

  # Formulário de novo link
  def new
    @link = current_user.links.new
  end

  # Cria um link encurtado
  def create
    @link = current_user.links.new(link_params)
    if @link.save
      redirect_to links_path, notice: "Link encurtado criado com sucesso!"
    else
      flash.now[:alert] = "Erro ao criar link!"
      render :new
    end
  end

  # Exclui um link
  def destroy
    @link.destroy
    redirect_to links_path, notice: "Link deletado!"
  end

  private

  # Busca o link pelo ID
  def set_link
    @link = Link.find(params[:id])
  end

  # Só permite acessar/excluir links do próprio usuário
  def authorize_link!
    redirect_to links_path, alert: "Acesso negado!" unless @link.user == current_user
  end

  # Só permite usuários logados
  def require_login
    redirect_to login_path, alert: "Você precisa estar logado" unless current_user
  end

  # Pega o usuário logado
  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  # Parâmetros permitidos
  def link_params
    params.require(:link).permit(:original_url)
  end
end
