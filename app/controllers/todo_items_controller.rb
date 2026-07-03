class TodoItemsController < ApplicationController
  before_action :set_todo_item, only: %i[ show edit update destroy mark_as_done mark_as_todo ]

  # GET /todo_items or /todo_items.json
  def index
    @todo_items = TodoItem.all
  end

  # GET /todo_items/1 or /todo_items/1.json
  def show
  end

  # GET /todo_items/new
  def new
    @todo_item = TodoItem.new
  end

  # GET /todo_items/1/edit
  def edit
  end

  # POST /todo_items or /todo_items.json
  def create
    @todo_item = TodoItem.new(todo_item_params)

    respond_to do |format|
      if @todo_item.save
        format.html { redirect_to @todo_item, notice: "Todo item was successfully created." }
        format.json { render :show, status: :created, location: @todo_item }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @todo_item.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /todo_items/1 or /todo_items/1.json
  def update
    respond_to do |format|
      if @todo_item.update(todo_item_params)
        format.html { redirect_to @todo_item, notice: "Todo item was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @todo_item }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @todo_item.errors, status: :unprocessable_content }
      end
    end
  end

  def mark_as_done
    sleep 5 # simulate slow network

    @todo_item.update!(done: true)

    render turbo_stream: turbo_stream.replace(@todo_item)
  end

  def mark_as_todo
    sleep 5 # simulate slow network

    @todo_item.update!(done: false)

    render turbo_stream: turbo_stream.replace(@todo_item)
  end

  # DELETE /todo_items/1 or /todo_items/1.json
  def destroy
    @todo_item.destroy!

    respond_to do |format|
      format.html { redirect_to todo_items_path, notice: "Todo item was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_todo_item
      @todo_item = TodoItem.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def todo_item_params
      params.expect(todo_item: [ :name, :done ])
    end
end
