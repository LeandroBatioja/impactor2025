module Api
  module V1
    class NeosController < ApplicationController
      def index
        neos = NeoObject.all
        render json: neos
      end

      def show
        neo = NeoObject.find(params[:id])
        render json: neo
      end

      def create
        neo = NeoObject.new(neo_params)
        if neo.save
          render json: neo, status: :created
        else
          render json: neo.errors, status: :unprocessable_entity
        end
      end

      private

      def neo_params
        params.require(:neo_object).permit(:name, :designation, :diameter_m, :velocity_km_s, :approach_date, :orbit_params)
      end
    end
  end
end
