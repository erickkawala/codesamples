class CodeSamplesController < ApplicationController
  before_action :set_code_sample, only: %i[ show edit update destroy ]

  # GET /code_samples or /code_samples.json
  def index
    @code_samples = CodeSample.all
  end

  # GET /code_samples/1 or /code_samples/1.json
  def show
  end

  # GET /code_samples/new
  def new
    @code_sample = CodeSample.new
  end

  # GET /code_samples/1/edit
  def edit
  end

  # POST /code_samples or /code_samples.json
  def create
    @code_sample = CodeSample.new(code_sample_params)

    respond_to do |format|
      if @code_sample.save
        format.html { redirect_to @code_sample, notice: "Code sample was successfully created." }
        format.json { render :show, status: :created, location: @code_sample }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @code_sample.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /code_samples/1 or /code_samples/1.json
  def update
    respond_to do |format|
      if @code_sample.update(code_sample_params)
        format.html { redirect_to @code_sample, notice: "Code sample was successfully updated." }
        format.json { render :show, status: :ok, location: @code_sample }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @code_sample.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /code_samples/1 or /code_samples/1.json
  def destroy
    @code_sample.destroy!

    respond_to do |format|
      format.html { redirect_to code_samples_path, status: :see_other, notice: "Code sample was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_code_sample
      @code_sample = CodeSample.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def code_sample_params
      params.expect(code_sample: [ :title, :language, :content, :description, :author, :published_at, :tags ])
    end
end
