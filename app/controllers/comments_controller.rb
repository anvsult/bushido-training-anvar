class CommentsController < ApplicationController
  def create
    @article = Article.find(params[:article_id])
    @comment = @article.comments.build(comment_params)
    if @comment.save
      redirect_to @article, notice: "Comment added."
    else
      redirect_to @article, alert: "Comment can't be blank."
    end
  end

  def destroy
    @article = Article.find(params[:article_id])
    @comment = @article.comments.find(params[:id])
    @comment.destroy
    redirect_to @article, notice: "Comment deleted."
  end

  private

  def comment_params
    params.require(:comment).permit(:author, :body)
  end
end
