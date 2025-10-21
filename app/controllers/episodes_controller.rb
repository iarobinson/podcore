class EpisodesController < ApplicationController
  before_actiono :authenticate_user!, except: %i[ index show ]
  before_action :set_episode, only: %i[ show edit update destroy ]

  # GET /episodes
  def index
    @episodes = Episode.all
  end

  # GET /episodes/1
  def show
  end

  # GET /episodes/new
  def new
    @episode = Episode.new
  end

  # GET /episodes/1/edit
  def edit
  end

  # POST /episodes
  def create
    @episode = Episode.new(episode_params)

    if @episode.save
      redirect_to @episode, notice: "Episode was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /episodes/1
  def update
    if @episode.update(episode_params)
      redirect_to @episode, notice: "Episode was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /episodes/1
  def destroy
    @episode.destroy!
    redirect_to episodes_path, notice: "Episode was successfully destroyed.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_episode
      @episode = Episode.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def episode_params
      params.expect(episode: [ :title, :description, :user_id ])
    end
end
