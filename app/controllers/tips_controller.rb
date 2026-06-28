class TipsController < ApplicationController

  def index
    @tips = Tip.all.order(created_at: :desc)
  end

  def show
    @tip = Tip.find_by(id: params[:id])
  end

  def new
    @tip = Tip.new
  end

  def create
    @tip=Tip.new(title: params[:title], content: params[:content])
    if @tip.save
      flash[:notice] = "投稿が完了しました"
      redirect_to("/tips/index")
    else
      render("tips/new", status: :unprocessable_entity)
    end
  end

  def edit
    @tip = Tip.find_by(id: params[:id])
  end

  def update
    @tip = Tip.find_by(id: params[:id])
    @tip.title = params[:title]
    @tip.content = params[:content]
    if @tip.save
      flash[:notice] = "編集が完了しました"
      redirect_to("/tips/index")
    else
      render("tips/edit", status: :unprocessable_entity)
    end
  end

  def destroy
    @tip = Tip.find_by(id: params[:id])
    @tip.destroy
    redirect_to("/tips/index")
  end
end
