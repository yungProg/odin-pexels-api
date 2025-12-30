class StaticPagesController < ApplicationController
  def index
    @client = Pexels::Client.new(ENV["PEXELS_KEY"])

    if params[:collection_id]
      begin
        @my_collections = @client.collections.find(params[:collection_id])
      rescue
        @error = "No collection found"
        render :index, status: :unprocessable_entity
      end
    end
  end
end
