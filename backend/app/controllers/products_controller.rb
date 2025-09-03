class ProductsController < ApplicationController
  def index
    @products = Product.includes(:category)
    
    # Apply filters
    @products = @products.by_category(params[:category_id]) if params[:category_id].present?
    @products = @products.in_stock if params[:in_stock] == 'true'
    
    # Search
    if params[:search].present?
      @products = @products.where('name ILIKE ? OR description ILIKE ?', 
                                "%#{params[:search]}%", "%#{params[:search]}%")
    end
    
    # Sort
    case params[:sort]
    when 'price_low'
      @products = @products.order(price_cents: :asc)
    when 'price_high'
      @products = @products.order(price_cents: :desc)
    when 'newest'
      @products = @products.order(created_at: :desc)
    else
      @products = @products.order(created_at: :desc)
    end
    
    render json: @products, each_serializer: ProductSerializer
  end
  
  def show
    @product = Product.find(params[:id])
    render json: @product, serializer: ProductSerializer
  end
  
  def categories
    @categories = Category.all
    render json: @categories
  end
end
