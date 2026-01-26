class OrderItemsController < ApplicationController
  before_action :set_order_item, only: %i[show edit update destroy]

  # GET /order_items
  def index
    @order_items = OrderItem.includes(:order, :product).order(created_at: :desc)
  end

  # GET /order_items/1
  def show
  end

  # GET /order_items/new
  def new
    @order_item = OrderItem.new
  end

  # GET /order_items/1/edit
  def edit
  end

  # POST /order_items
  def create
    @order_item = OrderItem.new(order_item_params)

    respond_to do |format|
      if @order_item.save
        format.html { redirect_to @order_item, notice: "Pozycja zamówienia została utworzona." }
        format.json { render :show, status: :created, location: @order_item }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @order_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /order_items/1
  def update
    respond_to do |format|
      if @order_item.update(order_item_params)
        format.html { redirect_to @order_item, notice: "Pozycja zamówienia została zaktualizowana.", status: :see_other }
        format.json { render :show, status: :ok, location: @order_item }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @order_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /order_items/1
  def destroy
    @order_item.destroy!

    respond_to do |format|
      format.html { redirect_to order_items_path, notice: "Pozycja zamówienia została usunięta.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_order_item
    @order_item = OrderItem.find(params.require(:id))
  end

  # tylko te pola użytkownik ma prawo podać; ceny liczy model na podstawie produktu
  def order_item_params
    params.require(:order_item).permit(:order_id, :product_id, :quantity)
  end
end
