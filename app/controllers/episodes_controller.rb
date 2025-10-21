class EpisodesController < ApplicationController
  before_action :authenticate_user!, except: %i[ index show ]
  before_action :set_show
  before_action :set_episode, only: %i[ show edit update destroy ]

  def index
    @episodes = @show.episodes.order(created_at: :desc)
  end

  def show
  end

  def new
    @episode = @show.episodes.build
  end

  def edit
  end

  # POST /episodes
  def create
    @episode = @show.episodes.build(episode_params)

    respond_to do |format|
      if @episode.save
        format.turbo_stream
        format.html { redirect_to [@show, @episode], notice: "Episode was successfully created." }
        format.json { render :show, status: :created, location: [@show, @episode] }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @episode.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /episodes/1
  def update
    if @episode.update(episode_params)
      redirect_to  [@show, @episode], notice: "Episode updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /episodes/1
  def destroy
    @episode.destroy!
    respond_to do |format|
      format.html { redirect_to show_episodes_path(@show), notice: "Episode deleted.", status: :see_other }
      format.turbo_stream
    end
  end

  private
    def set_show
      @show = Show.find_by!(slug: params[:show_slug])
    end

    def set_episode
      @episode = @show.episodes.find(params[:id])
    end

    def episode_params
      params.require(:episode).permit(:title, :description, :audio_file)
    end
end
