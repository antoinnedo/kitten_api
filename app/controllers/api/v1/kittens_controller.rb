class Api::V1::KittensController < ApplicationController
  def index
    kittens = Kitten.all
    render json: kittens, status: :ok
  end

  def show
    kitten = Kitten.find(param[:id])
    render json: kitten, status: :ok
  rescue ActiveRecord::RecordNotFound
    render json:{ error: "KittenNotFound" }, status: :not_found
  end

  def create
    kitten = Kitten.new(kitten_params)
    if kitten.save
      render json: kitten, status: :created
    else
      render json: { errors: kitten.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    kitten = Kitten.find(params[:id])
    if kitten.update(kitten_params)
      render json: kitten, status: :ok
    else
      render json: { errors: kitten.errors.full_messages }, status: :unprocessable_entity
    end
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Kitten not found" }, status: :not_found
  end

  def destroy
    kitten =Kitten.find(params[:id])
    kitten.destroy
    head :no_content
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Kitten not found" }, status: :not_found
  end

  private

  def kitten_params
    params.require(:kitten).permit(:name, :age, :cuteness, :softness)
  end
end
