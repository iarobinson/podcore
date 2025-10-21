class ShowsController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :set_show, only: %i[show edit update destroy]

  def index
    @shows = Show.all.order(created_at: :desc)
  end

  def show
  end

  def new
    @show = current_user.shows.build
  end

  def create
    @show = current_user.shows.build(show_params)
  
    respond_to do |format|
      if @show.save
        format.html { redirect_to shows_path, notice: "Show created successfully." }
        format.turbo_stream do
          # explicitly pass current_user and signed_in to partial
          render turbo_stream: turbo_stream.prepend(
            "shows",
            partial: "shows/show",
            locals: { show: @show, current_user: current_user, signed_in: user_signed_in? }
          )
        end
      else
        format.html { render :new, status: :unprocessable_entity }
        format.turbo_stream { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
  end

  def edit
  end

  def destroy
  end

  private

  def set_show
    @show = Show.find_by!(slug: params[:slug])
  end

  def show_params
    params.require(:show).permit(:title, :host, :website, :description, :subtitle,
                                 :feed_url, :category, :category_one, :category_two,
                                 :category_three, :itunes_contact_email)
  end
end
